import { initializeApp } from 'firebase-admin/app';
import { getFirestore, FieldValue, Timestamp } from 'firebase-admin/firestore';
import { getMessaging } from 'firebase-admin/messaging';
import { logger } from 'firebase-functions';
import * as functions from 'firebase-functions/v1';

initializeApp();

type TransactionData = {
  amount?: number | string;
  createdAt?: Timestamp;
  title?: string;
  type?: string;
  userId?: string;
  uid?: string;
  user_id?: string;
  userID?: string;
  cardId?: string;
};

type SuspicionResult = {
  suspicious: boolean;
  reason?: string;
};

function resolveUserId(transaction: TransactionData): string | undefined {
  const candidates = [
    transaction.userId,
    transaction.uid,
    transaction.user_id,
    transaction.userID,
  ];

  return candidates.find((candidate) =>
    typeof candidate === 'string' && candidate.trim().length > 0,
  );
}

function resolveAmount(transaction: TransactionData): number | undefined {
  if (typeof transaction.amount === 'number') {
    return Number.isFinite(transaction.amount) ? transaction.amount : undefined;
  }

  if (typeof transaction.amount === 'string') {
    const parsedAmount = Number(transaction.amount);
    return Number.isFinite(parsedAmount) ? parsedAmount : undefined;
  }

  return undefined;
}

function evaluateTransactionRisk(transaction: TransactionData): SuspicionResult {
  const amount = resolveAmount(transaction) ?? 0;
  const type = (transaction.type ?? '').toLowerCase();
  const title = (transaction.title ?? '').toLowerCase();

  if (amount >= 200) {
    return { suspicious: true, reason: 'high_amount' };
  }

  if (type == 'transfer' && amount >= 120) {
    return { suspicious: true, reason: 'risky_transfer' };
  }

  if (title.includes('atm') && amount >= 80) {
    return { suspicious: true, reason: 'atm_pattern' };
  }

  return { suspicious: false };
}

export const onTransactionCreatedCreateFraudAlert = functions
  .region('us-central1')
  .firestore.document('transactions/{transactionId}')
  .onCreate(async (snapshot, context) => {
    const transactionId = context.params.transactionId;
    const transaction = snapshot.data() as TransactionData | undefined;

    if (!transaction) {
      logger.warn('No transaction snapshot found in event.', { transactionId });
      return;
    }

    const userId = resolveUserId(transaction);
    const amount = resolveAmount(transaction);

    if (!userId || amount == null) {
      logger.warn('Transaction missing required fields (userId/amount).', {
        transactionId,
        transaction,
      });
      return;
    }

    const normalizedTransaction: TransactionData = {
      ...transaction,
      userId,
      amount,
    };

    const risk = evaluateTransactionRisk(normalizedTransaction);
    if (!risk.suspicious) {
      logger.info('Transaction does not match suspicious criteria.', {
        transactionId,
      });
      return;
    }

    const db = getFirestore();
    const occurredAt = transaction.createdAt ?? Timestamp.now();
    const merchantName = transaction.title ?? 'Unknown merchant';

    const alertRef = db.collection('fraud_alerts').doc();
    await alertRef.set({
      cardId: transaction.cardId ?? 'unknown-card',
  userId,
      transactionId,
      merchantName,
  amount,
      occurredAt,
      status: 'pending',
      reason: risk.reason ?? 'rule_triggered',
      createdAt: FieldValue.serverTimestamp(),
      updatedAt: FieldValue.serverTimestamp(),
    });

    const notification = {
      notification: {
        title: 'Suspicious transaction detected',
        body: `Did you make this purchase of $${amount.toFixed(2)}?`,
      },
      data: {
        type: 'fraud_alert',
        route: '/security-center',
        alertId: alertRef.id,
        transactionId,
      },
      android: {
        priority: 'high' as const,
      },
      apns: {
        payload: {
          aps: { sound: 'default' },
        },
      },
    };

    const demoTopic = 'fraud_alerts_demo';
  const userTopic = `fraud_alerts_user_${userId}`;

    const [demoResult, userResult] = await Promise.all([
      getMessaging().send({ topic: demoTopic, ...notification }),
      getMessaging().send({ topic: userTopic, ...notification }),
    ]);

    logger.info('Fraud alert created and notifications sent.', {
      transactionId,
      alertId: alertRef.id,
      demoMessageId: demoResult,
      userMessageId: userResult,
    });
  });
