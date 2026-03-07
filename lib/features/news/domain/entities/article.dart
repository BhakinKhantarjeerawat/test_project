import 'news_endpoint.dart';

/// Core domain entity representing a news article.
///
/// Kept as a plain immutable Dart class — no code-gen dependency.
/// Shared by both the news feed feature and the saved articles feature.
class Article {
  const Article({
    required this.id,
    required this.title,
    required this.snippet,
    required this.sourceUrl,
    required this.publishedAt,
    required this.endpoint,
    this.thumbnailUrl,
    this.sourceName,
  });

  /// The article URL is used as a stable unique identifier.
  final String id;
  final String title;
  final String snippet;
  final String? thumbnailUrl;
  final String sourceUrl;
  final DateTime publishedAt;
  final String? sourceName;

  /// Which endpoint this article was fetched from; preserved for filtering.
  final NewsEndpoint endpoint;

  Article copyWith({
    String? id,
    String? title,
    String? snippet,
    String? thumbnailUrl,
    String? sourceUrl,
    DateTime? publishedAt,
    String? sourceName,
    NewsEndpoint? endpoint,
  }) {
    return Article(
      id: id ?? this.id,
      title: title ?? this.title,
      snippet: snippet ?? this.snippet,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      publishedAt: publishedAt ?? this.publishedAt,
      sourceName: sourceName ?? this.sourceName,
      endpoint: endpoint ?? this.endpoint,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'snippet': snippet,
        'thumbnailUrl': thumbnailUrl,
        'sourceUrl': sourceUrl,
        'publishedAt': publishedAt.toIso8601String(),
        'sourceName': sourceName,
        'endpoint': endpoint.name,
      };

  factory Article.fromMap(Map<String, dynamic> map) => Article(
        id: map['id'] as String,
        title: map['title'] as String,
        snippet: map['snippet'] as String,
        thumbnailUrl: map['thumbnailUrl'] as String?,
        sourceUrl: map['sourceUrl'] as String,
        publishedAt: DateTime.parse(map['publishedAt'] as String),
        sourceName: map['sourceName'] as String?,
        endpoint: NewsEndpoint.values.firstWhere(
          (e) => e.name == map['endpoint'],
          orElse: () => NewsEndpoint.latest,
        ),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Article && id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Article(id: $id, title: $title)';
}
