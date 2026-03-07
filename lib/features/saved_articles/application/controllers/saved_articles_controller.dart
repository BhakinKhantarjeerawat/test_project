import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../news/domain/entities/article.dart';
import '../../domain/repositories/saved_articles_repository.dart';
import '../providers/saved_articles_providers.dart';

/// Manages the list of user-saved articles.
///
/// [Notifier] (not AsyncNotifier) is used because the Hive box is pre-opened
/// at app start, making the initial [build] call fully synchronous.
///
/// Optimistic UI: state is updated immediately so the bookmark icon
/// responds without waiting for the disk write to complete.
class SavedArticlesController extends Notifier<List<Article>> {
  SavedArticlesRepository get _repository =>
      ref.read(savedArticlesRepositoryProvider);

  @override
  List<Article> build() => _repository.getSavedArticles();

  Future<void> saveArticle(Article article) async {
    // Optimistic update
    state = [article, ...state];
    await _repository.saveArticle(article);
  }

  Future<void> unsaveArticle(String articleId) async {
    // Optimistic update
    state = state.where((a) => a.id != articleId).toList();
    await _repository.unsaveArticle(articleId);
  }
}
