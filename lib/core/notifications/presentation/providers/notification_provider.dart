import 'package:bank_app/core/notifications/data/datasources/notification_remote_datasource.dart';
import 'package:bank_app/core/notifications/data/repositories/notification_repository_impl.dart';
import 'package:bank_app/core/notifications/domain/repositories/notification_repository.dart';
import 'package:bank_app/core/notifications/notification_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService.instance;
});

final notificationDatasourceProvider = Provider<NotificationRemoteDatasource>((
  ref,
) {
  return NotificationRemoteDatasourceImpl(
    messaging: FirebaseMessaging.instance,
    firestore: FirebaseFirestore.instance,
    auth: FirebaseAuth.instance,
  );
});

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  return NotificationRepositoryImpl(ref.watch(notificationDatasourceProvider));
});

final notificationProvider =
    NotifierProvider<NotificationNotifier, NotificationState>(
      NotificationNotifier.new,
    );

sealed class NotificationState {
  const NotificationState();
}

final class NotificationInitial extends NotificationState {
  const NotificationInitial();
}

final class NotificationLoading extends NotificationState {
  const NotificationLoading();
}

final class NotificationReady extends NotificationState {
  const NotificationReady();
}

final class NotificationError extends NotificationState {
  final String message;

  const NotificationError(this.message);
}

class NotificationNotifier extends Notifier<NotificationState> {
  @override
  NotificationState build() {
    return const NotificationInitial();
  }

  Future<void> initialize() async {
    try {
      state = const NotificationLoading();

      final service = ref.read(notificationServiceProvider);

      await service.initialize();

      final repository = ref.read(notificationRepositoryProvider);

      final token = await repository.getToken();

      if (token != null) {
        await repository.saveToken(token);
      }

      state = const NotificationReady();
    } catch (e) {
      state = NotificationError(e.toString());
    }
  }

  Future<void> removeToken() async {
    try {
      final repository = ref.read(notificationRepositoryProvider);

      await repository.removeToken();
    } catch (e) {
      state = NotificationError(e.toString());
    }
  }
}
