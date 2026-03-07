import 'package:kotk_test/features/news/domain/entities/article.dart';
import 'package:kotk_test/features/news/domain/entities/news_endpoint.dart';

/// Factories for creating test [Article] instances.
class TestArticle {
  TestArticle._();

  static Article make({
    String id = 'https://example.com/article-1',
    String title = 'Test Article Title',
    String snippet = 'This is a test article snippet.',
    String? thumbnailUrl = 'https://example.com/image.jpg',
    String sourceUrl = 'https://example.com/article-1',
    DateTime? publishedAt,
    String sourceName = 'Test Source',
    NewsEndpoint endpoint = NewsEndpoint.latest,
  }) {
    return Article(
      id: id,
      title: title,
      snippet: snippet,
      thumbnailUrl: thumbnailUrl,
      sourceUrl: sourceUrl,
      publishedAt: publishedAt ?? DateTime(2026, 3, 7, 10, 30),
      sourceName: sourceName,
      endpoint: endpoint,
    );
  }

  static List<Article> makeList(int count, {NewsEndpoint endpoint = NewsEndpoint.latest}) {
    return List.generate(
      count,
      (i) => make(
        id: 'https://example.com/article-$i',
        title: 'Article $i',
        snippet: 'Snippet for article $i',
        endpoint: endpoint,
      ),
    );
  }
}
