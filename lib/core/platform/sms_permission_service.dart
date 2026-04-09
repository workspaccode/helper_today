abstract class SmsPermissionService {
  Future<bool> requestPermission();
  Future<bool> hasPermission();
}
