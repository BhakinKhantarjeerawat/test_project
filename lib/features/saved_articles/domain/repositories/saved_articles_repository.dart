import '../../../news/domain/entities/article.dart';

/// Contract for persisting and retrieving user-saved articles.
abstract interface class SavedArticlesRepository {
  /// Returns all saved articles synchronously (Hive box is pre-opened).
  List<Article> getSavedArticles();

  Future<void> saveArticle(Article article);

  Future<void> unsaveArticle(String articleId);

  bool isArticleSaved(String articleId);
}
