import 'package:flutter_test/flutter_test.dart';
import 'package:kotk_test/features/news/data/dto/article_dto.dart';
import 'package:kotk_test/features/news/data/dto/article_source_dto.dart';
import 'package:kotk_test/features/news/domain/entities/news_endpoint.dart';

void main() {
  group('ArticleDto', () {
    test('fromJson maps all fields correctly', () {
      final json = {
        'title': 'Breaking News',
        'description': 'A big story just broke.',
        'content': 'Full content here...',
        'url': 'https://news.example.com/breaking',
        'image': 'https://news.example.com/img.jpg',
        'publishedAt': '2026-03-07T10:00:00Z',
        'source': {'name': 'Example News', 'url': 'https://news.example.com'},
      };

      final dto = ArticleDto.fromJson(json);

      expect(dto.title, 'Breaking News');
      expect(dto.description, 'A big story just broke.');
      expect(dto.url, 'https://news.example.com/breaking');
      expect(dto.image, 'https://news.example.com/img.jpg');
      expect(dto.source.name, 'Example News');
    });

    test('fromJson uses fallback values for missing fields', () {
      final dto = ArticleDto.fromJson({
        'source': {'name': '', 'url': ''},
      });

      expect(dto.title, 'No title');
      expect(dto.description, '');
      expect(dto.url, '');
      expect(dto.image, isNull);
    });

    test('toDomain maps to Article entity correctly', () {
      final dto = ArticleDto(
        title: 'Tech Article',
        description: 'Summary.',
        url: 'https://tech.example.com/1',
        publishedAt: '2026-03-07T08:00:00Z',
        source: const ArticleSourceDto(
          name: 'Tech Blog',
          url: 'https://tech.example.com',
        ),
        image: 'https://tech.example.com/img.png',
      );

      final article = dto.toDomain(NewsEndpoint.technology);

      expect(article.id, dto.url);
      expect(article.title, dto.title);
      expect(article.snippet, dto.description);
      expect(article.thumbnailUrl, dto.image);
      expect(article.sourceUrl, dto.url);
      expect(article.sourceName, 'Tech Blog');
      expect(article.endpoint, NewsEndpoint.technology);
    });

    test('toDomain sets sourceName to null when source name is empty', () {
      final dto = ArticleDto(
        title: 'Title',
        description: 'Desc',
        url: 'https://example.com',
        publishedAt: '2026-03-07T00:00:00Z',
        source: const ArticleSourceDto(name: '', url: ''),
      );

      final article = dto.toDomain(NewsEndpoint.latest);
      expect(article.sourceName, isNull);
    });

    test('toDomain falls back to DateTime.now on invalid publishedAt', () {
      final dto = ArticleDto(
        title: 'Title',
        description: 'Desc',
        url: 'https://example.com',
        publishedAt: 'not-a-date',
        source: const ArticleSourceDto(name: 'Source', url: ''),
      );

      // Should not throw
      final article = dto.toDomain(NewsEndpoint.latest);
      expect(article.publishedAt, isNotNull);
    });
  });
}
