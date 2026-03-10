/// API configuration constants.
///
/// Replace [gnewsApiKey] with your GNews API key from https://gnews.io
/// For production, pass via --dart-define=GNEWS_API_KEY=your_key
class ApiConstants {
  ApiConstants._();

  static const String gnewsApiKey = String.fromEnvironment(
    'GNEWS_API_KEY',
    defaultValue: 'e8c0ca40be39557561aea4b91ac18611',
  );

  static const String gnewsBaseUrl = 'https://gnews.io/api/v4';

  /// Maximum number of articles to fetch per request (GNews free tier: 10).
  static const int maxArticlesPerRequest = 10;
}
