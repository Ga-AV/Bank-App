import { readFileSync } from 'node:fs';
import { resolve } from 'node:path';

import { initializeApp, applicationDefault, cert, App } from 'firebase-admin/app';
import { getFirestore, FieldValue, Timestamp } from 'firebase-admin/firestore';

interface SeedCard {
  id: string;
  status: 'active' | 'locked';
  updatedAt: Date;
}

interface SeedFraudAlert {
  id: string;
  cardId: string;
  transactionId: string;
  merchantName: string;
  amount: number;
  occurredAt: Date;
  status: 'pending' | 'confirmed' | 'denied';
  respondedAt?: Date;
}

interface SeedFraudCase {
  id: string;
  alertId: string;
  cardId: string;
  status: 'open' | 'inReview' | 'resolved';
  createdAt: Date;
}

function initializeFirebaseApp(): App {
  const serviceAccountPath = process.env.FIREBASE_SERVICE_ACCOUNT_PATH;
  const projectId = process.env.FIREBASE_PROJECT_ID;

  if (serviceAccountPath) {
    const absolutePath = resolve(serviceAccountPath);
    const raw = readFileSync(absolutePath, 'utf8');
    const serviceAccount = JSON.parse(raw);

    return initializeApp({
      credential: cert(serviceAccount),
      projectId: projectId ?? serviceAccount.project_id,
    });
  }

  return initializeApp({
    credential: applicationDefault(),
    ...(projectId ? { projectId } : {}),
  });
}

function seedData() {
  const now = new Date();
  const oneHourAgo = new Date(now.getTime() - 60 * 60 * 1000);
  const twoHoursAgo = new Date(now.getTime() - 2 * 60 * 60 * 1000);
  const oneDayAgo = new Date(now.getTime() - 24 * 60 * 60 * 1000);

  const cards: SeedCard[] = [
    { id: 'card-001', status: 'active', updatedAt: now },
    { id: 'card-002', status: 'locked', updatedAt: oneHourAgo },
  ];

  const fraudAlerts: SeedFraudAlert[] = [
    {
      id: 'alert-001',
      cardId: 'card-001',
      transactionId: 'txn-1001',
      merchantName: 'Coffee Shop',
      amount: 25.0,
      occurredAt: twoHoursAgo,
      status: 'pending',
    },
    {
      id: 'alert-002',
      cardId: 'card-001',
      transactionId: 'txn-1002',
      merchantName: 'Online Store',
      amount: 220.0,
      occurredAt: oneHourAgo,
      status: 'pending',
    },
    {
      id: 'alert-003',
      cardId: 'card-002',
      transactionId: 'txn-1003',
      merchantName: 'Electronics Outlet',
      amount: 999.0,
      occurredAt: oneDayAgo,
      status: 'denied',
      respondedAt: oneHourAgo,
    },
  ];

  const fraudCases: SeedFraudCase[] = [
    {
      id: 'case-001',
      alertId: 'alert-003',
      cardId: 'card-002',
      status: 'open',
      createdAt: oneHourAgo,
    },
  ];

  return { cards, fraudAlerts, fraudCases };
}

async function upsertCards(cards: SeedCard[]) {
  const db = getFirestore();

  for (const card of cards) {
    await db.collection('cards').doc(card.id).set(
      {
        cardId: card.id,
        status: card.status,
        updatedAt: Timestamp.fromDate(card.updatedAt),
        seededAt: FieldValue.serverTimestamp(),
      },
      { merge: true },
    );
  }
}

async function upsertFraudAlerts(alerts: SeedFraudAlert[]) {
  const db = getFirestore();

  for (const alert of alerts) {
    await db.collection('fraud_alerts').doc(alert.id).set(
      {
        cardId: alert.cardId,
        transactionId: alert.transactionId,
        merchantName: alert.merchantName,
        amount: alert.amount,
        occurredAt: Timestamp.fromDate(alert.occurredAt),
        status: alert.status,
        respondedAt: alert.respondedAt
            ? Timestamp.fromDate(alert.respondedAt)
            : null,
        seededAt: FieldValue.serverTimestamp(),
      },
      { merge: true },
    );
  }
}

async function upsertFraudCases(cases: SeedFraudCase[]) {
  const db = getFirestore();

  for (const fraudCase of cases) {
    await db.collection('fraud_cases').doc(fraudCase.id).set(
      {
        alertId: fraudCase.alertId,
        cardId: fraudCase.cardId,
        status: fraudCase.status,
        createdAt: Timestamp.fromDate(fraudCase.createdAt),
        seededAt: FieldValue.serverTimestamp(),
      },
      { merge: true },
    );
  }
}

async function run(): Promise<void> {
  const app = initializeFirebaseApp();
  const db = getFirestore(app);

  const { cards, fraudAlerts, fraudCases } = seedData();

  console.log('🚀 Seeding Firestore collections...');
  console.log(`Project: ${app.options.projectId ?? 'from default credentials'}`);

  await upsertCards(cards);
  await upsertFraudAlerts(fraudAlerts);
  await upsertFraudCases(fraudCases);

  console.log('✅ Seed completed successfully.');
  console.log(`- cards: ${cards.length}`);
  console.log(`- fraud_alerts: ${fraudAlerts.length}`);
  console.log(`- fraud_cases: ${fraudCases.length}`);
}

run().catch((error: unknown) => {
  console.error('❌ Seed failed.');
  console.error(error);
  process.exitCode = 1;
});
