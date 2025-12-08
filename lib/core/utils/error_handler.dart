import 'package:campaign_manager/core/services/http_service.dart';

/// Utility class for extracting user-friendly error messages from exceptions
class ErrorHandler {
  /// Extracts error message from various exception types
  ///
  /// Handles:
  /// - HttpException (preserves API error message)
  /// - Standard Exception (removes "Exception: " prefix)
  /// - Generic errors (converts to string)
  static String getErrorMessage(dynamic error) {
    if (error is HttpException) {
      return error.message;
    } else if (error is Exception) {
      return error.toString().replaceAll('Exception: ', '');
    } else {
      return error.toString();
    }
  }

  /// Alternative method for handling errors with default fallback message
  static String getErrorMessageWithFallback(
    dynamic error, {
    String fallback = 'An unexpected error occurred',
  }) {
    try {
      return getErrorMessage(error);
    } catch (e) {
      return fallback;
    }
  }
}
