abstract class AppException implements Exception {
  const AppException(this.message);
  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

class DatabaseException extends AppException {
  const DatabaseException(super.message);
}

class SmsPermissionException extends AppException {
  const SmsPermissionException(super.message);
}

class SmsParseException extends AppException {
  const SmsParseException(super.message);
}

class PdfGenerationException extends AppException {
  const PdfGenerationException(super.message);
}

class NetworkException extends AppException {
  const NetworkException(super.message);
}

class NotFoundException extends AppException {
  const NotFoundException(super.message);
}

class ValidationException extends AppException {
  const ValidationException(super.message);
}
