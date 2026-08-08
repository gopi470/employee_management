import 'package:dio/dio.dart';
import '../../exceptions/app_exception.dart';

/// Maps every [DioException] to a typed [AppException] subtype.
/// This keeps all error-handling logic in one place — screens only deal
/// with domain-specific exceptions, not raw Dio types.
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final appEx = _map(err);
    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        error: appEx,
        message: appEx.message,
        type: err.type,
        response: err.response,
      ),
    );
  }

  AppException _map(DioException err) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutException();

      case DioExceptionType.connectionError:
        return const NetworkException();

      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode ?? 0;
        final data = err.response?.data;
        final message = _extractMessage(data);

        if (statusCode == 401 || statusCode == 403) {
          return AuthException(message ?? 'Authentication failed.');
        }
        if (statusCode == 404) {
          return NotFoundException(message ?? 'Resource not found.');
        }
        if (statusCode == 422 || statusCode == 400) {
          final errors = _extractErrors(data);
          return ValidationException(message ?? 'Validation failed.', errors: errors);
        }
        if (statusCode >= 500) {
          return ServerException(message ?? 'Server error.', statusCode);
        }
        return UnknownException(message ?? 'Unexpected error ($statusCode).');

      case DioExceptionType.cancel:
        return const UnknownException('Request was cancelled.');

      default:
        if (err.error is AppException) return err.error as AppException;
        return UnknownException(err.message ?? 'An unexpected error occurred.');
    }
  }

  String? _extractMessage(dynamic data) {
    if (data is Map) {
      return data['message']?.toString() ?? data['error']?.toString();
    }
    return null;
  }

  Map<String, List<String>>? _extractErrors(dynamic data) {
    if (data is Map && data['errors'] is Map) {
      return (data['errors'] as Map).map(
        (k, v) => MapEntry(
          k.toString(),
          (v is List) ? v.map((e) => e.toString()).toList() : [v.toString()],
        ),
      );
    }
    return null;
  }
}
