import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/local_db/app_database.dart';
import '../../../../core/network/dio_client.dart';
import '../../data/datasources/news_local_datasource.dart';
import '../../data/datasources/news_remote_datasource.dart';
import '../../data/repositories/news_repository_impl.dart';
import '../../domain/entities/article.dart';
import '../../domain/entities/news_endpoint.dart';
import '../../domain/repositories/news_repository.dart';
import '../controllers/articles_controller.dart';
import '../state/news_state.dart';

// ─── Infrastructure ────────────────────────────────────────────────────────

final dioProvider = Provider<Dio>((ref) => DioClient.create());

final newsRemoteDatasourceProvider = Provider<NewsRemoteDatasource>(
  (ref) => NewsRemoteDatasource(dio: ref.watch(dioProvider)),
);

final newsLocalDatasourceProvider = Provider<NewsLocalDatasource>(
  (ref) => NewsLocalDatasource(db: ref.watch(appDatabaseProvider)),
);

final newsRepositoryProvider = Provider<NewsRepository>(
  (ref) => NewsRepositoryImpl(
    remoteDatasource: ref.watch(newsRemoteDatasourceProvider),
    localDatasource: ref.watch(newsLocalDatasourceProvider),
  ),
);

// ─── State ─────────────────────────────────────────────────────────────────

/// Currently selected news endpoint. Defaults to [NewsEndpoint.latest].
final selectedEndpointProvider = StateProvider<NewsEndpoint>(
  (ref) => NewsEndpoint.latest,
);

/// Main async state: fetched articles + current navigation index.
final articlesControllerProvider =
    AsyncNotifierProvider<ArticlesController, NewsState>(
  ArticlesController.new,
);

/// Derived: the article currently shown on screen, or null.
final currentArticleProvider = Provider<Article?>((ref) {
  return ref.watch(articlesControllerProvider).whenOrNull(
        data: (state) => state.currentArticle,
      );
});
