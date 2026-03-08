import 'dart:convert';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/local_db/app_database.dart';
import '../../domain/entities/article.dart';
import '../../domain/entities/news_endpoint.dart';

/// Reads and writes cached news articles using the Drift [NewsCaches] table.
///
/// One row per endpoint stores the entire article list as a JSON blob.
/// This mirrors the previous Hive approach while keeping the datasource
/// interface identical (from the repository's perspective).
class NewsLocalDatasource {
  const NewsLocalDatasource({required this.db});

  final AppDatabase db;

  Future<void> cacheArticles(
    NewsEndpoint endpoint,
    List<Article> articles,
  ) async {
    try {
      final key = _cacheKey(endpoint);
      final json = jsonEncode(articles.map((a) => a.toMap()).toList());
      await db.into(db.newsCaches).insertOnConflictUpdate(
            NewsCachesCompanion.insert(endpointKey: key, articlesJson: json),
          );
    } catch (e) {
      // Cache write failures are non-fatal — log and continue.
      assert(() {
        // ignore: avoid_print
        print('[NewsLocalDatasource] cache write failed: $e');
        return true;
      }());
    }
  }

  Future<List<Article>> getCachedArticles(NewsEndpoint endpoint) async {
    try {
      final row = await (db.select(db.newsCaches)
            ..where((t) => t.endpointKey.equals(_cacheKey(endpoint))))
          .getSingleOrNull();
      if (row == null) return [];
      final list = jsonDecode(row.articlesJson) as List<dynamic>;
      return list
          .whereType<Map<String, dynamic>>()
          .map(Article.fromMap)
          .toList();
    } catch (e) {
      throw CacheException('Failed to read cached articles: $e');
    }
  }

  String _cacheKey(NewsEndpoint endpoint) => 'articles_${endpoint.name}';
}
