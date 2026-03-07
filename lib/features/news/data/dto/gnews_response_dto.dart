import 'article_dto.dart';

/// DTO for the top-level GNews API response envelope.
///
/// GNews can return application-level errors inside a 200 response body
/// (e.g., quota exceeded), so [errors] is checked before [articles].
class GNewsResponseDto {
  const GNewsResponseDto({
    required this.totalArticles,
    required this.articles,
    this.errors,
  });

  final int totalArticles;
  final List<ArticleDto> articles;

  /// Non-null and non-empty when GNews returns an API-level error message
  /// instead of (or alongside) articles.
  final List<String>? errors;

  factory GNewsResponseDto.fromJson(Map<String, dynamic> json) {
    final rawErrors = json['errors'];
    final List<String>? errors = rawErrors is List
        ? rawErrors.whereType<String>().toList()
        : null;

    final rawArticles = json['articles'] as List<dynamic>? ?? [];
    final articles = rawArticles
        .whereType<Map<String, dynamic>>()
        .map(ArticleDto.fromJson)
        .toList();

    return GNewsResponseDto(
      totalArticles: json['totalArticles'] as int? ?? articles.length,
      articles: articles,
      errors: (errors?.isEmpty ?? true) ? null : errors,
    );
  }
}
