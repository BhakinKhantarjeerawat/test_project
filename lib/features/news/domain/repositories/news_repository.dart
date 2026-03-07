import '../entities/article.dart';
import '../entities/news_endpoint.dart';

/// Contract for retrieving news articles.
/// The implementation decides whether to fetch from remote, cache, or both.
abstract interface class NewsRepository {
  Future<List<Article>> fetchArticles(NewsEndpoint endpoint);
}
