import '../../../../core/errors/app_exception.dart';
import '../../domain/entities/article.dart';
import '../../domain/entities/news_endpoint.dart';
import '../../domain/repositories/news_repository.dart';
import '../datasources/news_local_datasource.dart';
import '../datasources/news_remote_datasource.dart';

/// Concrete [NewsRepository].
///
/// Strategy:
/// 1. Always try the remote API first.
/// 2. On success, write to cache (fire-and-forget) and return remote data.
/// 3. On [RateLimitException] or [NetworkException], fall back to the
///    local cache. If the cache is also empty the exception propagates
///    so the UI can show an appropriate message.
class NewsRepositoryImpl implements NewsRepository {
  const NewsRepositoryImpl({
    required this.remoteDatasource,
    required this.localDatasource,
  });

  final NewsRemoteDatasource remoteDatasource;
  final NewsLocalDatasource localDatasource;

  @override
  Future<List<Article>> fetchArticles(NewsEndpoint endpoint) async {
    try {
      final articles = await remoteDatasource.fetchArticles(endpoint);
      // Fire-and-forget — never block the UI on a cache write.
      localDatasource.cacheArticles(endpoint, articles).ignore();
      return articles;
    } on RateLimitException {
      final cached = await localDatasource.getCachedArticles(endpoint);
      if (cached.isNotEmpty) return cached;
      rethrow;
    } on NetworkException {
      final cached = await localDatasource.getCachedArticles(endpoint);
      if (cached.isNotEmpty) return cached;
      rethrow;
    }
  }
}
