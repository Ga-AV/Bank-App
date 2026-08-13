import '../../domain/repositories/notification_repository.dart';
import '../datasources/notification_remote_datasource.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDatasource datasource;

  NotificationRepositoryImpl(this.datasource);

  @override
  Future<String?> getToken() {
    return datasource.getToken();
  }

  @override
  Future<void> saveToken(String token) {
    return datasource.saveToken(token);
  }

  @override
  Future<void> removeToken() {
    return datasource.removeToken();
  }
}
