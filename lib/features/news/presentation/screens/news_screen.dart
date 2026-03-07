import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/error_state_widget.dart';
import '../../application/providers/news_providers.dart';
import '../../application/state/news_state.dart';
import '../widgets/article_card.dart';
import '../widgets/article_navigation_bar.dart';
import '../widgets/endpoint_selector.dart';

/// The main screen of the app.
///
/// Layout (top-to-bottom):
///   AppBar  →  EndpointSelector  →  ArticleCard (scrollable)
///                                →  ArticleNavigationBar (pinned)
class NewsScreen extends ConsumerWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncState = ref.watch(articlesControllerProvider);
    final controller = ref.read(articlesControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'News Feed',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Saved articles',
            icon: const Icon(Icons.bookmarks_rounded),
            onPressed: () => context.push('/saved'),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          const EndpointSelector(),
          const Divider(height: 1),
          Expanded(
            child: RefreshIndicator.adaptive(
              onRefresh: controller.refresh,
              child: asyncState.when(
                loading: () => const _LoadingBody(),
                error: (error, _) => _ErrorBody(error: error, onRetry: controller.refresh),
                data: (NewsState state) => _ArticleBody(state: state),
              ),
            ),
          ),
          const ArticleNavigationBar(),
        ],
      ),
    );
  }
}

// ─── Loading state ──────────────────────────────────────────────────────────

class _LoadingBody extends StatelessWidget {
  const _LoadingBody();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: const [
        SizedBox(height: 120),
        Center(child: CircularProgressIndicator.adaptive()),
        SizedBox(height: 16),
        Center(
          child: Text('Fetching latest news…'),
        ),
      ],
    );
  }
}

// ─── Error state ────────────────────────────────────────────────────────────

class _ErrorBody extends StatelessWidget {
  const _ErrorBody({required this.error, required this.onRetry});

  final Object error;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.55,
          child: ErrorStateWidget(
            error: error,
            onRetry: onRetry,
          ),
        ),
      ],
    );
  }
}

// ─── Data state ─────────────────────────────────────────────────────────────

class _ArticleBody extends StatelessWidget {
  const _ArticleBody({required this.state});

  final NewsState state;

  @override
  Widget build(BuildContext context) {
    if (state.articles.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [
          SizedBox(height: 80),
          EmptyStateWidget(
            message: 'No articles found for this category today.\n'
                'Pull down to refresh or try another endpoint.',
          ),
        ],
      );
    }

    final article = state.currentArticle!;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        ArticleCard(article: article),
      ],
    );
  }
}
