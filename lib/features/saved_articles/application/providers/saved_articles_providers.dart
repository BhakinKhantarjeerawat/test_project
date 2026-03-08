import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/local_db/app_database.dart';
import '../../../news/domain/entities/article.dart';
import '../../data/datasources/saved_articles_local_datasource.dart';
import '../../data/repositories/saved_articles_repository_impl.dart';
import '../../domain/repositories/saved_articles_repository.dart';
import '../controllers/saved_articles_controller.dart';

// ─── Infrastructure ────────────────────────────────────────────────────────

final savedArticlesLocalDatasourceProvider =
    Provider<SavedArticlesLocalDatasource>(
  (ref) => SavedArticlesLocalDatasource(db: ref.watch(appDatabaseProvider)),
);

final savedArticlesRepositoryProvider = Provider<SavedArticlesRepository>(
  (ref) => SavedArticlesRepositoryImpl(
    localDatasource: ref.watch(savedArticlesLocalDatasourceProvider),
  ),
);

// ─── State ─────────────────────────────────────────────────────────────────

/// The authoritative list of saved articles.
/// [AsyncNotifier] because Drift queries are async.
final savedArticlesControllerProvider =
    AsyncNotifierProvider<SavedArticlesController, List<Article>>(
  SavedArticlesController.new,
);

/// Derived family provider — cheaply checks if a single article is saved.
/// Returns false while the list is still loading.
final isArticleSavedProvider = Provider.family<bool, String>((ref, articleId) {
  final saved = ref.watch(savedArticlesControllerProvider);
  return saved.whenOrNull(
        data: (list) => list.any((a) => a.id == articleId),
      ) ??
      false;
});
