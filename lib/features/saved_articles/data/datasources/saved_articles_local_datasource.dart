import 'package:drift/drift.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/local_db/app_database.dart';
import '../../../news/domain/entities/article.dart';
import '../../../news/domain/entities/news_endpoint.dart';

/// Persists saved articles in the Drift [SavedArticles] table.
///
/// All methods are async — Drift's API is fully asynchronous.
/// The caller (controller) performs an optimistic UI update before awaiting
/// the disk write so the bookmark icon responds instantly.
class SavedArticlesLocalDatasource {
  const SavedArticlesLocalDatasource({required this.db});

  final AppDatabase db;

  Future<List<Article>> getAll() async {
    try {
      final rows = await db.select(db.savedArticles).get();
      // Most recently inserted rows appear last in SQLite by default;
      // reverse so the most-recently saved article appears first.
      return rows.reversed.map(_rowToArticle).toList();
    } catch (e) {
      throw CacheException('Failed to load saved articles: $e');
    }
  }

  Future<void> save(Article article) async {
    try {
      await db
          .into(db.savedArticles)
          .insertOnConflictUpdate(_articleToCompanion(article));
    } catch (e) {
      throw CacheException('Failed to save article: $e');
    }
  }

  Future<void> remove(String articleId) async {
    try {
      await (db.delete(db.savedArticles)
            ..where((t) => t.id.equals(articleId)))
          .go();
    } catch (e) {
      throw CacheException('Failed to remove article: $e');
    }
  }

  Future<bool> contains(String articleId) async {
    final row = await (db.select(db.savedArticles)
          ..where((t) => t.id.equals(articleId)))
        .getSingleOrNull();
    return row != null;
  }

  // ─── Mapping helpers ──────────────────────────────────────────────────

  Article _rowToArticle(SavedArticle row) => Article(
        id: row.id,
        title: row.title,
        snippet: row.snippet,
        sourceUrl: row.sourceUrl,
        publishedAt: DateTime.parse(row.publishedAt),
        endpoint: NewsEndpoint.values.firstWhere(
          (e) => e.name == row.endpoint,
          orElse: () => NewsEndpoint.latest,
        ),
        thumbnailUrl: row.thumbnailUrl,
        sourceName: row.sourceName,
      );

  SavedArticlesCompanion _articleToCompanion(Article article) =>
      SavedArticlesCompanion.insert(
        id: article.id,
        title: article.title,
        snippet: article.snippet,
        sourceUrl: article.sourceUrl,
        publishedAt: article.publishedAt.toIso8601String(),
        endpoint: article.endpoint.name,
        thumbnailUrl: Value(article.thumbnailUrl),
        sourceName: Value(article.sourceName),
      );
}
