import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotk_test/core/errors/app_exception.dart';
import 'package:kotk_test/features/news/application/providers/news_providers.dart';
import 'package:kotk_test/features/news/application/state/news_state.dart';
import 'package:kotk_test/features/news/domain/entities/news_endpoint.dart';
import 'package:kotk_test/features/news/domain/repositories/news_repository.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/test_article.dart';

class MockNewsRepository extends Mock implements NewsRepository {}

void main() {
  late MockNewsRepository mockRepository;

  setUp(() {
    mockRepository = MockNewsRepository();
    registerFallbackValue(NewsEndpoint.latest);
  });

  ProviderContainer makeContainer({NewsEndpoint endpoint = NewsEndpoint.latest}) {
    return ProviderContainer(
      overrides: [
        newsRepositoryProvider.overrideWithValue(mockRepository),
        selectedEndpointProvider.overrideWith((ref) => endpoint),
      ],
    );
  }

  group('ArticlesController', () {
    test('build() loads articles and sets currentIndex to 0', () async {
      final articles = TestArticle.makeList(5);
      when(() => mockRepository.fetchArticles(any()))
          .thenAnswer((_) async => articles);

      final container = makeContainer();
      addTearDown(container.dispose);

      final state = await container.read(articlesControllerProvider.future);

      expect(state.articles, articles);
      expect(state.currentIndex, 0);
    });

    test('build() exposes error when repository throws', () async {
      when(() => mockRepository.fetchArticles(any()))
          .thenThrow(const RateLimitException());

      final container = makeContainer();
      addTearDown(container.dispose);

      // Await the future — it will throw, so we catch it and check state.
      await expectLater(
        container.read(articlesControllerProvider.future),
        throwsA(isA<RateLimitException>()),
      );

      final settled = container.read(articlesControllerProvider);
      expect(settled.hasError, isTrue);
      expect(settled.error, isA<RateLimitException>());
    });

    test('next() increments currentIndex', () async {
      final articles = TestArticle.makeList(3);
      when(() => mockRepository.fetchArticles(any()))
          .thenAnswer((_) async => articles);

      final container = makeContainer();
      addTearDown(container.dispose);

      await container.read(articlesControllerProvider.future);
      container.read(articlesControllerProvider.notifier).next();

      final state = container.read(articlesControllerProvider).requireValue;
      expect(state.currentIndex, 1);
    });

    test('previous() decrements currentIndex', () async {
      final articles = TestArticle.makeList(3);
      when(() => mockRepository.fetchArticles(any()))
          .thenAnswer((_) async => articles);

      final container = makeContainer();
      addTearDown(container.dispose);

      await container.read(articlesControllerProvider.future);
      container.read(articlesControllerProvider.notifier).next();
      container.read(articlesControllerProvider.notifier).next();
      container.read(articlesControllerProvider.notifier).previous();

      final state = container.read(articlesControllerProvider).requireValue;
      expect(state.currentIndex, 1);
    });

    test('next() does not go past last article', () async {
      final articles = TestArticle.makeList(2);
      when(() => mockRepository.fetchArticles(any()))
          .thenAnswer((_) async => articles);

      final container = makeContainer();
      addTearDown(container.dispose);

      await container.read(articlesControllerProvider.future);
      container.read(articlesControllerProvider.notifier).next();
      container.read(articlesControllerProvider.notifier).next(); // should be no-op

      final state = container.read(articlesControllerProvider).requireValue;
      expect(state.currentIndex, 1); // last index for 2 articles
    });

    test('previous() does not go before first article', () async {
      final articles = TestArticle.makeList(3);
      when(() => mockRepository.fetchArticles(any()))
          .thenAnswer((_) async => articles);

      final container = makeContainer();
      addTearDown(container.dispose);

      await container.read(articlesControllerProvider.future);
      container.read(articlesControllerProvider.notifier).previous(); // no-op

      final state = container.read(articlesControllerProvider).requireValue;
      expect(state.currentIndex, 0);
    });
  });

  group('NewsState', () {
    test('canGoBack is false at index 0', () {
      final state = NewsState(articles: TestArticle.makeList(3), currentIndex: 0);
      expect(state.canGoBack, isFalse);
    });

    test('canGoForward is false at last index', () {
      final state = NewsState(articles: TestArticle.makeList(3), currentIndex: 2);
      expect(state.canGoForward, isFalse);
    });

    test('currentArticle returns correct article by index', () {
      final articles = TestArticle.makeList(3);
      final state = NewsState(articles: articles, currentIndex: 1);
      expect(state.currentArticle, articles[1]);
    });

    test('currentArticle returns null when articles list is empty', () {
      const state = NewsState(articles: [], currentIndex: 0);
      expect(state.currentArticle, isNull);
    });
  });
}
