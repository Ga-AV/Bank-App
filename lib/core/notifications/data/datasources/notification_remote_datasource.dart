import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

abstract class NotificationRemoteDatasource {
  Future<String?> getToken();

  Future<void> saveToken(String token);

  Future<void> removeToken();
}

class NotificationRemoteDatasourceImpl implements NotificationRemoteDatasource {
  final FirebaseMessaging messaging;
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  NotificationRemoteDatasourceImpl({
    required this.messaging,
    required this.firestore,
    required this.auth,
  });

  @override
  Future<String?> getToken() {
    return messaging.getToken();
  }

  @override
  Future<void> saveToken(String token) async {
    final user = auth.currentUser;

    if (user == null) {
      return;
    }

    await firestore.collection('users').doc(user.uid).set({
      'fcmToken': token,
      'fcmTokenUpdatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  @override
  Future<void> removeToken() async {
    final user = auth.currentUser;

    if (user == null) {
      return;
    }

    await firestore.collection('users').doc(user.uid).set({
      'fcmToken': FieldValue.delete(),
    }, SetOptions(merge: true));
  }
}
