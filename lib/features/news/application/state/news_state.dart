import '../../domain/entities/article.dart';

/// Represents the in-memory navigation state for the news feed.
///
/// [AsyncNotifier] provides the async shell (loading / error / data).
/// This class holds what lives *inside* the data value — the article list
/// and the currently viewed index — so that prev/next navigation is an
/// instant synchronous state mutation, not a network round-trip.
class NewsState {
  const NewsState({
    required this.articles,
    required this.currentIndex,
  });

  final List<Article> articles;
  final int currentIndex;

  bool get canGoBack => currentIndex > 0;
  bool get canGoForward => currentIndex < articles.length - 1;

  /// The article currently on screen, or null when the list is empty.
  Article? get currentArticle =>
      articles.isEmpty ? null : articles[currentIndex];

  /// Total number of fetched articles, useful for the position indicator.
  int get total => articles.length;

  NewsState copyWith({List<Article>? articles, int? currentIndex}) {
    return NewsState(
      articles: articles ?? this.articles,
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NewsState &&
          articles == other.articles &&
          currentIndex == other.currentIndex;

  @override
  int get hashCode => Object.hash(articles, currentIndex);
}
