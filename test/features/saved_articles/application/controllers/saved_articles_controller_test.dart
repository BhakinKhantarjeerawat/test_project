import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotk_test/features/news/domain/entities/article.dart';
import 'package:kotk_test/features/saved_articles/application/providers/saved_articles_providers.dart';
import 'package:kotk_test/features/saved_articles/domain/repositories/saved_articles_repository.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/test_article.dart';

class MockSavedArticlesRepository extends Mock
    implements SavedArticlesRepository {}

void main() {
  late MockSavedArticlesRepository mockRepository;

  setUp(() {
    mockRepository = MockSavedArticlesRepository();
    registerFallbackValue(TestArticle.make());
  });

  ProviderContainer makeContainer({List<Article> initial = const []}) {
    when(() => mockRepository.getSavedArticles()).thenReturn(initial);
    return ProviderContainer(
      overrides: [
        savedArticlesRepositoryProvider.overrideWithValue(mockRepository),
      ],
    );
  }

  group('SavedArticlesController', () {
    test('build() loads initial saved articles from repository', () {
      final articles = TestArticle.makeList(3);
      final container = makeContainer(initial: articles);
      addTearDown(container.dispose);

      final state = container.read(savedArticlesControllerProvider);
      expect(state, articles);
    });

    test('saveArticle adds article and persists via repository', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final article = TestArticle.make();
      when(() => mockRepository.saveArticle(article))
          .thenAnswer((_) async {});

      await container
          .read(savedArticlesControllerProvider.notifier)
          .saveArticle(article);

      expect(
        container.read(savedArticlesControllerProvider),
        contains(article),
      );
      verify(() => mockRepository.saveArticle(article)).called(1);
    });

    test('unsaveArticle removes article and persists via repository', () async {
      final article = TestArticle.make();
      final container = makeContainer(initial: [article]);
      addTearDown(container.dispose);

      when(() => mockRepository.unsaveArticle(article.id))
          .thenAnswer((_) async {});

      await container
          .read(savedArticlesControllerProvider.notifier)
          .unsaveArticle(article.id);

      expect(
        container.read(savedArticlesControllerProvider),
        isNot(contains(article)),
      );
      verify(() => mockRepository.unsaveArticle(article.id)).called(1);
    });

    test('isArticleSavedProvider returns true for a saved article', () {
      final article = TestArticle.make();
      final container = makeContainer(initial: [article]);
      addTearDown(container.dispose);

      final isSaved =
          container.read(isArticleSavedProvider(article.id));
      expect(isSaved, isTrue);
    });

    test('isArticleSavedProvider returns false for an unsaved article', () {
      final container = makeContainer();
      addTearDown(container.dispose);

      final isSaved = container.read(isArticleSavedProvider('unknown-id'));
      expect(isSaved, isFalse);
    });
  });
}
