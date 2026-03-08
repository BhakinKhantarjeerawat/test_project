import '../../../news/domain/entities/article.dart';
import '../../domain/repositories/saved_articles_repository.dart';
import '../datasources/saved_articles_local_datasource.dart';

class SavedArticlesRepositoryImpl implements SavedArticlesRepository {
  const SavedArticlesRepositoryImpl({required this.localDatasource});

  final SavedArticlesLocalDatasource localDatasource;

  @override
  Future<List<Article>> getSavedArticles() => localDatasource.getAll();

  @override
  Future<void> saveArticle(Article article) => localDatasource.save(article);

  @override
  Future<void> unsaveArticle(String articleId) =>
      localDatasource.remove(articleId);

  @override
  Future<bool> isArticleSaved(String articleId) =>
      localDatasource.contains(articleId);
}
