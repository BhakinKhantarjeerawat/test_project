import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/error_state_widget.dart';
import '../../application/providers/saved_articles_providers.dart';
import '../widgets/saved_article_tile.dart';

/// Lists all user-saved articles with the option to remove each one.
///
/// Now consumes [AsyncValue] because [SavedArticlesController] is an
/// [AsyncNotifier] (Drift queries are async).
class SavedArticlesScreen extends ConsumerWidget {
  const SavedArticlesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final savedAsync = ref.watch(savedArticlesControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Saved Articles',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          // Only show "Clear all" once data has loaded and is non-empty.
          if (savedAsync.valueOrNull?.isNotEmpty == true)
            TextButton.icon(
              onPressed: () => _confirmClearAll(context, ref),
              icon: const Icon(Icons.delete_sweep_rounded),
              label: const Text('Clear all'),
            ),
        ],
      ),
      body: savedAsync.when(
        loading: () =>
            const Center(child: CircularProgressIndicator.adaptive()),
        error: (error, _) => ErrorStateWidget(error: error),
        data: (articles) => articles.isEmpty
            ? const EmptyStateWidget(
                icon: Icons.bookmarks_outlined,
                message: "You haven't saved any articles yet.\n"
                    'Tap the bookmark icon on any article to save it here.',
              )
            : ListView.builder(
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                itemCount: articles.length,
                itemBuilder: (context, index) =>
                    SavedArticleTile(article: articles[index]),
              ),
      ),
    );
  }

  Future<void> _confirmClearAll(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear all saved articles?'),
        content: const Text('This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Clear all'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      final controller =
          ref.read(savedArticlesControllerProvider.notifier);
      // Read the current list from AsyncValue — safe because the "Clear all"
      // button only renders when data is already loaded.
      final articles = ref.read(savedArticlesControllerProvider).requireValue;
      for (final article in articles) {
        await controller.unsaveArticle(article.id);
      }
    }
  }
}
