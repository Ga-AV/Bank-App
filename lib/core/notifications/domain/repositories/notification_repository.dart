abstract class NotificationRepository {
  Future<String?> getToken();

  Future<void> saveToken(String token);

  Future<void> removeToken();
}
