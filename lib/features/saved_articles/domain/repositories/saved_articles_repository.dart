import '../../../news/domain/entities/article.dart';

/// Contract for persisting and retrieving user-saved articles.
/// All methods are async — the data layer uses Drift (SQLite).
abstract interface class SavedArticlesRepository {
  Future<List<Article>> getSavedArticles();

  Future<void> saveArticle(Article article);

  Future<void> unsaveArticle(String articleId);

  Future<bool> isArticleSaved(String articleId);
}
