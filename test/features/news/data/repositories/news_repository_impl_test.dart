import 'package:flutter_test/flutter_test.dart';
import 'package:kotk_test/core/errors/app_exception.dart';
import 'package:kotk_test/features/news/data/datasources/news_local_datasource.dart';
import 'package:kotk_test/features/news/data/datasources/news_remote_datasource.dart';
import 'package:kotk_test/features/news/data/repositories/news_repository_impl.dart';
import 'package:kotk_test/features/news/domain/entities/news_endpoint.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/test_article.dart';

class MockNewsRemoteDatasource extends Mock implements NewsRemoteDatasource {}

class MockNewsLocalDatasource extends Mock implements NewsLocalDatasource {}

void main() {
  late MockNewsRemoteDatasource remote;
  late MockNewsLocalDatasource local;
  late NewsRepositoryImpl repository;

  setUp(() {
    remote = MockNewsRemoteDatasource();
    local = MockNewsLocalDatasource();
    repository = NewsRepositoryImpl(
      remoteDatasource: remote,
      localDatasource: local,
    );
  });

  group('fetchArticles', () {
    const endpoint = NewsEndpoint.latest;

    test('returns remote articles and caches them on success', () async {
      final articles = TestArticle.makeList(3);
      when(() => remote.fetchArticles(endpoint))
          .thenAnswer((_) async => articles);
      when(() => local.cacheArticles(endpoint, articles))
          .thenAnswer((_) async {});

      final result = await repository.fetchArticles(endpoint);

      expect(result, articles);
      verify(() => remote.fetchArticles(endpoint)).called(1);
    });

    test('falls back to cache on RateLimitException when cache is non-empty',
        () async {
      final cached = TestArticle.makeList(2);
      when(() => remote.fetchArticles(endpoint))
          .thenThrow(const RateLimitException());
      // getCachedArticles is now async
      when(() => local.getCachedArticles(endpoint))
          .thenAnswer((_) async => cached);

      final result = await repository.fetchArticles(endpoint);

      expect(result, cached);
    });

    test('rethrows RateLimitException when cache is empty', () async {
      when(() => remote.fetchArticles(endpoint))
          .thenThrow(const RateLimitException());
      when(() => local.getCachedArticles(endpoint))
          .thenAnswer((_) async => []);

      await expectLater(
        () => repository.fetchArticles(endpoint),
        throwsA(isA<RateLimitException>()),
      );
    });

    test('falls back to cache on NetworkException', () async {
      final cached = TestArticle.makeList(5);
      when(() => remote.fetchArticles(endpoint))
          .thenThrow(const NetworkException());
      when(() => local.getCachedArticles(endpoint))
          .thenAnswer((_) async => cached);

      final result = await repository.fetchArticles(endpoint);
      expect(result, cached);
    });

    test('rethrows NetworkException when cache is empty', () async {
      when(() => remote.fetchArticles(endpoint))
          .thenThrow(const NetworkException());
      when(() => local.getCachedArticles(endpoint))
          .thenAnswer((_) async => []);

      await expectLater(
        () => repository.fetchArticles(endpoint),
        throwsA(isA<NetworkException>()),
      );
    });
  });
}
