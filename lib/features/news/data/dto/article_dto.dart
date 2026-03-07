import '../../domain/entities/article.dart';
import '../../domain/entities/news_endpoint.dart';
import 'article_source_dto.dart';

/// DTO that mirrors a single article object from the GNews `/top-headlines` response.
///
/// Intentionally keeps raw API field names and types.
/// Only [toDomain] converts to the clean [Article] entity — keeping API
/// concerns out of the rest of the app.
class ArticleDto {
  const ArticleDto({
    required this.title,
    required this.description,
    required this.url,
    required this.publishedAt,
    required this.source,
    this.content,
    this.image,
  });

  final String title;
  final String description;
  final String? content;
  final String url;
  final String? image;
  final String publishedAt;
  final ArticleSourceDto source;

  factory ArticleDto.fromJson(Map<String, dynamic> json) => ArticleDto(
        title: json['title'] as String? ?? 'No title',
        description: json['description'] as String? ?? '',
        content: json['content'] as String?,
        url: json['url'] as String? ?? '',
        image: json['image'] as String?,
        publishedAt: json['publishedAt'] as String? ?? DateTime.now().toIso8601String(),
        source: ArticleSourceDto.fromJson(
          json['source'] as Map<String, dynamic>? ?? {},
        ),
      );

  /// Maps this DTO to the domain [Article] entity.
  /// The article URL is used as the unique ID.
  Article toDomain(NewsEndpoint endpoint) => Article(
        id: url,
        title: title,
        snippet: description,
        thumbnailUrl: image,
        sourceUrl: url,
        publishedAt: _parseDate(publishedAt),
        sourceName: source.name.isNotEmpty ? source.name : null,
        endpoint: endpoint,
      );

  DateTime _parseDate(String raw) {
    try {
      return DateTime.parse(raw);
    } catch (_) {
      return DateTime.now();
    }
  }
}
