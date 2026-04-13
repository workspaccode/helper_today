abstract class BiometricService {
  Future<bool> isAvailable();
  Future<List<String>> getAvailableTypes();
  Future<bool> authenticate({required String reason});
}
