import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/repositories/news_repository.dart';
import '../providers/news_providers.dart';
import '../state/news_state.dart';

/// Manages the async fetch lifecycle and synchronous prev/next navigation.
///
/// Design decisions:
/// - [AsyncNotifier<NewsState>] is the right tool: the initial load is async
///   (network/cache) but navigation is instant (just mutating an index).
/// - [selectedEndpointProvider] is *watched* inside [build], so changing the
///   endpoint automatically re-invokes [build], fetching new articles and
///   resetting the index to 0.
/// - [NewsRepository] is accessed via [ref.read] inside methods (not [watch])
///   to avoid unintended rebuilds.
class ArticlesController extends AsyncNotifier<NewsState> {
  @override
  Future<NewsState> build() async {
    final endpoint = ref.watch(selectedEndpointProvider);
    final repository = ref.read(newsRepositoryProvider);
    final articles = await repository.fetchArticles(endpoint);
    return NewsState(articles: articles, currentIndex: 0);
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final endpoint = ref.read(selectedEndpointProvider);
      final repository = ref.read(newsRepositoryProvider);
      final articles = await repository.fetchArticles(endpoint);
      return NewsState(articles: articles, currentIndex: 0);
    });
  }

  void next() {
    state.whenData((s) {
      if (s.canGoForward) {
        state = AsyncData(s.copyWith(currentIndex: s.currentIndex + 1));
      }
    });
  }

  void previous() {
    state.whenData((s) {
      if (s.canGoBack) {
        state = AsyncData(s.copyWith(currentIndex: s.currentIndex - 1));
      }
    });
  }
}
