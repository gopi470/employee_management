/// Typed exception hierarchy for the LusailGSS network layer.
/// All Dio exceptions are mapped to one of these subtypes by [ErrorInterceptor].
sealed class AppException implements Exception {
  final String message;
  const AppException(this.message);

  @override
  String toString() => message;
}

/// HTTP 401 / 403 — token expired or insufficient privileges.
class AuthException extends AppException {
  const AuthException([super.message = 'Authentication failed. Please sign in again.']);
}

/// HTTP 404 — resource not found.
class NotFoundException extends AppException {
  const NotFoundException([super.message = 'The requested resource was not found.']);
}

/// HTTP 422 / 400 — server rejected the request payload.
class ValidationException extends AppException {
  final Map<String, List<String>>? errors;
  const ValidationException(super.message, {this.errors});
}

/// HTTP 5xx — internal server error.
class ServerException extends AppException {
  final int? statusCode;
  const ServerException([super.message = 'Server error. Please try again later.', this.statusCode]);
}

/// No internet / DNS failure / timeout.
class NetworkException extends AppException {
  const NetworkException([super.message = 'No internet connection. Please check your network.']);
}

/// Request timed out.
class TimeoutException extends AppException {
  const TimeoutException([super.message = 'Request timed out. Please try again.']);
}

/// Catch-all for unexpected errors.
class UnknownException extends AppException {
  const UnknownException([super.message = 'An unexpected error occurred.']);
}
