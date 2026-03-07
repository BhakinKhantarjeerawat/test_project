/// DTO for the `source` object inside a GNews article response.
class ArticleSourceDto {
  const ArticleSourceDto({
    required this.name,
    required this.url,
  });

  final String name;
  final String url;

  factory ArticleSourceDto.fromJson(Map<String, dynamic> json) =>
      ArticleSourceDto(
        name: json['name'] as String? ?? '',
        url: json['url'] as String? ?? '',
      );
}
