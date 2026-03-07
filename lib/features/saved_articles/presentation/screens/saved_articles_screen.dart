import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/empty_state_widget.dart';
import '../../application/providers/saved_articles_providers.dart';
import '../widgets/saved_article_tile.dart';

/// Lists all user-saved articles with the option to remove each one.
class SavedArticlesScreen extends ConsumerWidget {
  const SavedArticlesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final savedArticles = ref.watch(savedArticlesControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Saved Articles',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          if (savedArticles.isNotEmpty)
            TextButton.icon(
              onPressed: () => _confirmClearAll(context, ref),
              icon: const Icon(Icons.delete_sweep_rounded),
              label: const Text('Clear all'),
            ),
        ],
      ),
      body: savedArticles.isEmpty
          ? const EmptyStateWidget(
              icon: Icons.bookmarks_outlined,
              message: 'You haven\'t saved any articles yet.\n'
                  'Tap the bookmark icon on any article to save it here.',
            )
          : ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 24),
              itemCount: savedArticles.length,
              itemBuilder: (context, index) =>
                  SavedArticleTile(article: savedArticles[index]),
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
      final articles = ref.read(savedArticlesControllerProvider);
      for (final article in articles) {
        await controller.unsaveArticle(article.id);
      }
    }
  }
}
