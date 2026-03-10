import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:kotk_test/core/errors/app_exception.dart';
import 'package:kotk_test/features/news/application/controllers/articles_controller.dart';
import 'package:kotk_test/features/news/application/providers/news_providers.dart';
import 'package:kotk_test/features/news/application/state/news_state.dart';
import 'package:kotk_test/features/news/domain/entities/news_endpoint.dart';
import 'package:kotk_test/features/news/presentation/screens/news_screen.dart';
import 'package:kotk_test/features/saved_articles/application/providers/saved_articles_providers.dart';
import 'package:kotk_test/features/saved_articles/domain/repositories/saved_articles_repository.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/test_article.dart';

// ─── Mocks ──────────────────────────────────────────────────────────────────

class MockArticlesController extends AsyncNotifier<NewsState>
    implements ArticlesController {
  final AsyncValue<NewsState> _state;
  MockArticlesController(this._state);

  @override
  Future<NewsState> build() async {
    state = _state;
    return _state.requireValue;
  }

  @override
  Future<void> refresh() async {}

  @override
  void next() {}

  @override
  void previous() {}
}

class MockSavedArticlesRepository extends Mock
    implements SavedArticlesRepository {}

// ─── Helpers ────────────────────────────────────────────────────────────────

Widget buildTestWidget({
  required AsyncValue<NewsState> articlesState,
  SavedArticlesRepository? savedRepo,
}) {
  final mockSavedRepo = savedRepo ?? _emptyMockSavedRepo();
  return ProviderScope(
    overrides: [
      articlesControllerProvider.overrideWith(
        () => MockArticlesController(articlesState),
      ),
      savedArticlesRepositoryProvider.overrideWithValue(mockSavedRepo),
    ],
    child: MaterialApp.router(
      routerConfig: GoRouter(
        routes: [GoRoute(path: '/', builder: (_, __) => const NewsScreen())],
      ),
    ),
  );
}

MockSavedArticlesRepository _emptyMockSavedRepo() {
  final repo = MockSavedArticlesRepository();
  // getSavedArticles is now async (Drift)
  when(() => repo.getSavedArticles()).thenAnswer((_) async => []);
  return repo;
}

// ─── Tests ───────────────────────────────────────────────────────────────────

void main() {
  setUpAll(() {
    registerFallbackValue(TestArticle.make());
    registerFallbackValue(NewsEndpoint.latest);
  });

  group('NewsScreen', () {
    testWidgets('shows loading indicator when state is loading', (tester) async {
      await tester.pumpWidget(
        buildTestWidget(articlesState: const AsyncValue.loading()),
      );

      expect(find.byType(CircularProgressIndicator), findsWidgets);
    });

    testWidgets('shows error widget when state has error', (tester) async {
      await tester.pumpWidget(
        buildTestWidget(
          articlesState: AsyncValue.error(
            const NetworkException(),
            StackTrace.empty,
          ),
        ),
      );
      await tester.pump();

      expect(find.text('No connection'), findsOneWidget);
    });

    testWidgets('shows rate-limit error message correctly', (tester) async {
      await tester.pumpWidget(
        buildTestWidget(
          articlesState: AsyncValue.error(
            const RateLimitException(),
            StackTrace.empty,
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Daily limit reached'), findsOneWidget);
    });

    testWidgets('shows article card when articles are loaded', (tester) async {
      final articles = TestArticle.makeList(3);
      final state = NewsState(articles: articles, currentIndex: 0);

      await tester.pumpWidget(
        buildTestWidget(articlesState: AsyncData(state)),
      );
      await tester.pump();

      expect(find.text(articles[0].title), findsOneWidget);
      expect(find.text(articles[0].snippet), findsOneWidget);
    });

    testWidgets('shows empty state when articles list is empty', (tester) async {
      const state = NewsState(articles: [], currentIndex: 0);

      await tester.pumpWidget(
        buildTestWidget(articlesState: const AsyncData(state)),
      );
      await tester.pump();

      expect(find.text('No articles found for this category today.\nPull down to refresh or try another endpoint.'), findsOneWidget);
    });

    testWidgets('Previous button is disabled at first article', (tester) async {
      // thumbnailUrl: null avoids CachedNetworkImage pending async work in tests.
      final articles = List.generate(
        3,
        (i) => TestArticle.make(id: 'https://x.com/$i', thumbnailUrl: null),
      );
      final state = NewsState(articles: articles, currentIndex: 0);

      await tester.pumpWidget(buildTestWidget(articlesState: AsyncData(state)));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      final prevButton = tester.widget<ButtonStyleButton>(
        find.byKey(const Key('previous-article-button')),
      );
      expect(prevButton.onPressed, isNull);
    });

    testWidgets('Next button is disabled at last article', (tester) async {
      final articles = List.generate(
        3,
        (i) => TestArticle.make(id: 'https://x.com/$i', thumbnailUrl: null),
      );
      final state = NewsState(articles: articles, currentIndex: 2);

      await tester.pumpWidget(buildTestWidget(articlesState: AsyncData(state)));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      final nextButton = tester.widget<ButtonStyleButton>(
        find.byKey(const Key('next-article-button')),
      );
      expect(nextButton.onPressed, isNull);
    });

    testWidgets('shows bookmark icon in AppBar', (tester) async {
      final articles = TestArticle.makeList(1);
      final state = NewsState(articles: articles, currentIndex: 0);

      await tester.pumpWidget(
        buildTestWidget(articlesState: AsyncData(state)),
      );
      await tester.pump();

      expect(find.byIcon(Icons.bookmarks_rounded), findsOneWidget);
    });

    testWidgets('endpoint selector renders chips for visible endpoints',
        (tester) async {
      await tester.pumpWidget(
        buildTestWidget(articlesState: const AsyncValue.loading()),
      );

      // The selector is a horizontally scrolling list — not all chips may be
      // rendered in the test viewport. Confirm at least some chips are shown.
      expect(find.byType(FilterChip), findsAtLeastNWidgets(4));
    });

    testWidgets('article card does not overflow on a small (320 × 568) screen',
        (tester) async {
      // Simulate a small phone — the most common source of RenderFlex overflows.
      await tester.binding.setSurfaceSize(const Size(320, 568));
      // Always restore the default surface size, even if the test fails.
      addTearDown(() => tester.binding.setSurfaceSize(null));

      // NOTE: We do NOT override FlutterError.onError here.
      // The testWidgets framework already intercepts FlutterError.reportError
      // (which is how RenderFlex overflow errors are reported) and stores them
      // as a pending exception. tester.takeException() retrieves it — if
      // non-null, an overflow (or any other Flutter error) occurred.

      // Use intentionally long strings to stress-test layout on a narrow screen.
      // thumbnailUrl: null avoids CachedNetworkImage pending async work.
      final article = TestArticle.make(
        thumbnailUrl: null,
        title: 'Breaking: Very Long Article Headline That Could Cause Overflow',
        snippet: 'This is a long snippet that describes the article in detail '
            'and may wrap across multiple lines on a narrow screen.',
        sourceName: 'International News Broadcasting Corporation',
      );
      final state = NewsState(articles: [article], currentIndex: 0);

      await tester.pumpWidget(buildTestWidget(articlesState: AsyncData(state)));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      // Fails with a clear message if any RenderFlex overflow was reported.
      expect(tester.takeException(), isNull);
    });
  });
}
