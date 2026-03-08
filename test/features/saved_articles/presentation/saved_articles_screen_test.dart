import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotk_test/features/news/domain/entities/article.dart';
import 'package:kotk_test/features/saved_articles/application/providers/saved_articles_providers.dart';
import 'package:kotk_test/features/saved_articles/domain/repositories/saved_articles_repository.dart';
import 'package:kotk_test/features/saved_articles/presentation/screens/saved_articles_screen.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/test_article.dart';

class MockSavedArticlesRepository extends Mock
    implements SavedArticlesRepository {}

Widget buildScreen(List<Article> initial) {
  final repo = MockSavedArticlesRepository();
  // getSavedArticles is now async
  when(() => repo.getSavedArticles()).thenAnswer((_) async => initial);
  when(() => repo.unsaveArticle(any())).thenAnswer((_) async {});

  return ProviderScope(
    overrides: [
      savedArticlesRepositoryProvider.overrideWithValue(repo),
    ],
    child: const MaterialApp(home: SavedArticlesScreen()),
  );
}

void main() {
  setUpAll(() {
    registerFallbackValue(TestArticle.make());
  });

  group('SavedArticlesScreen', () {
    testWidgets('shows empty state when no saved articles', (tester) async {
      await tester.pumpWidget(buildScreen([]));
      // Pump twice: first frame (loading) + async resolution
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.textContaining("haven't saved any articles"), findsOneWidget);
    });

    testWidgets('renders list of saved articles', (tester) async {
      final articles = TestArticle.makeList(3);
      await tester.pumpWidget(buildScreen(articles));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));

      for (final article in articles) {
        expect(find.text(article.title), findsOneWidget);
      }
    });

    testWidgets('shows "Clear all" button when articles are present',
        (tester) async {
      final articles = TestArticle.makeList(2);
      await tester.pumpWidget(buildScreen(articles));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.text('Clear all'), findsOneWidget);
    });

    testWidgets('does not show "Clear all" button when list is empty',
        (tester) async {
      await tester.pumpWidget(buildScreen([]));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.text('Clear all'), findsNothing);
    });

    testWidgets('tapping unsave icon removes article from list', (tester) async {
      final article = TestArticle.make();
      await tester.pumpWidget(buildScreen([article]));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));

      await tester.tap(find.byIcon(Icons.bookmark_remove_rounded).first);
      await tester.pump();

      expect(find.text(article.title), findsNothing);
    });
  });
}
