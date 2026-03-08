import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../news/domain/entities/article.dart';
import '../../domain/repositories/saved_articles_repository.dart';
import '../providers/saved_articles_providers.dart';

/// Manages the list of user-saved articles.
///
/// Migrated from [Notifier] to [AsyncNotifier] because Drift's API is
/// fully async (SQLite queries run on a background isolate).
///
/// Optimistic UI: state is updated in-memory before awaiting the disk
/// write, so the bookmark icon flips instantly.
class SavedArticlesController extends AsyncNotifier<List<Article>> {
  SavedArticlesRepository get _repository =>
      ref.read(savedArticlesRepositoryProvider);

  @override
  Future<List<Article>> build() => _repository.getSavedArticles();

  Future<void> saveArticle(Article article) async {
    final current = state.valueOrNull ?? [];
    state = AsyncData([article, ...current]);
    await _repository.saveArticle(article);
  }

  Future<void> unsaveArticle(String articleId) async {
    final current = state.valueOrNull ?? [];
    state = AsyncData(current.where((a) => a.id != articleId).toList());
    await _repository.unsaveArticle(articleId);
  }
}
