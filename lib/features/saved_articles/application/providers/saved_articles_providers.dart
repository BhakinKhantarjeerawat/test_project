import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../news/domain/entities/article.dart';
import '../../data/datasources/saved_articles_local_datasource.dart';
import '../../data/repositories/saved_articles_repository_impl.dart';
import '../../domain/repositories/saved_articles_repository.dart';
import '../controllers/saved_articles_controller.dart';

// ─── Infrastructure ────────────────────────────────────────────────────────

final savedArticlesLocalDatasourceProvider =
    Provider<SavedArticlesLocalDatasource>(
  (ref) => SavedArticlesLocalDatasource(),
);

final savedArticlesRepositoryProvider = Provider<SavedArticlesRepository>(
  (ref) => SavedArticlesRepositoryImpl(
    localDatasource: ref.watch(savedArticlesLocalDatasourceProvider),
  ),
);

// ─── State ─────────────────────────────────────────────────────────────────

/// The authoritative list of saved articles.
final savedArticlesControllerProvider =
    NotifierProvider<SavedArticlesController, List<Article>>(
  SavedArticlesController.new,
);

/// Derived family provider — cheaply checks if a single article is saved
/// without a linear scan in the widget.
final isArticleSavedProvider = Provider.family<bool, String>((ref, articleId) {
  final saved = ref.watch(savedArticlesControllerProvider);
  return saved.any((a) => a.id == articleId);
});
