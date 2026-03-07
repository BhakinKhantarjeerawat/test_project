/// Sealed exception hierarchy for the application.
///
/// All errors bubble up as one of these types, keeping the UI and
/// repository layers decoupled from raw [DioException] or [HiveError].
sealed class AppException implements Exception {
  const AppException(this.message);
  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// Thrown when there is no internet connection or a network timeout.
final class NetworkException extends AppException {
  const NetworkException([
    super.message = 'No internet connection. Please check your network.',
  ]);
}

/// Thrown when the API rate limit / daily quota is exceeded.
final class RateLimitException extends AppException {
  const RateLimitException([
    super.message =
        'Daily API limit reached. Showing cached articles where available. '
            'Try again tomorrow or upgrade your plan.',
  ]);
}

/// Thrown when the remote API returns an unexpected error response.
final class ApiException extends AppException {
  const ApiException(super.message);
}

/// Thrown when JSON parsing / DTO mapping fails.
final class ParseException extends AppException {
  const ParseException([super.message = 'Failed to parse news data.']);
}

/// Thrown when reading from or writing to local storage fails.
final class CacheException extends AppException {
  const CacheException([super.message = 'Local storage error. Please restart the app.']);
}
