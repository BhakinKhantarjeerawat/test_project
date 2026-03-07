/// API configuration constants.
///
/// Replace [gnewsApiKey] with your GNews API key from https://gnews.io
/// For production, pass via --dart-define=GNEWS_API_KEY=your_key
class ApiConstants {
  ApiConstants._();

  static const String gnewsApiKey = String.fromEnvironment(
    'GNEWS_API_KEY',
    defaultValue: 'YOUR_GNEWS_API_KEY_HERE',
  );

  static const String gnewsBaseUrl = 'https://gnews.io/api/v4';

  /// Maximum number of articles to fetch per request (GNews free tier: 10).
  static const int maxArticlesPerRequest = 10;
}
