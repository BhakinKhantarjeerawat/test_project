import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/extensions/datetime_extensions.dart';
import '../../../news/domain/entities/article.dart';
import '../../application/providers/saved_articles_providers.dart';

/// A list tile representing a saved article.
/// Tapping opens the article; the trailing bookmark icon removes it.
class SavedArticleTile extends ConsumerWidget {
  const SavedArticleTile({super.key, required this.article});

  final Article article;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _openUrl(context, article.sourceUrl),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Thumbnail ─────────────────────────────────────────
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: _thumbnail(colorScheme),
              ),

              const SizedBox(width: 12),

              // ── Text content ──────────────────────────────────────
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (article.sourceName != null)
                      Text(
                        article.sourceName!,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    const SizedBox(height: 2),
                    Text(
                      article.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      article.snippet,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      article.publishedAt.articleTimestamp,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.outline,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Unsave button ─────────────────────────────────────
              IconButton(
                tooltip: 'Remove from saved',
                icon: Icon(
                  Icons.bookmark_remove_rounded,
                  color: colorScheme.primary,
                ),
                onPressed: () {
                  ref
                      .read(savedArticlesControllerProvider.notifier)
                      .unsaveArticle(article.id);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _thumbnail(ColorScheme colorScheme) {
    const size = 80.0;
    if (article.thumbnailUrl == null || article.thumbnailUrl!.isEmpty) {
      return Container(
        width: size,
        height: size,
        color: colorScheme.surfaceContainerHighest,
        child: Icon(
          Icons.newspaper_rounded,
          color: colorScheme.outlineVariant,
        ),
      );
    }
    return CachedNetworkImage(
      imageUrl: article.thumbnailUrl!,
      width: size,
      height: size,
      fit: BoxFit.cover,
      errorWidget: (_, __, ___) => Container(
        width: size,
        height: size,
        color: colorScheme.surfaceContainerHighest,
        child: Icon(Icons.broken_image_outlined, color: colorScheme.outline),
      ),
    );
  }

  Future<void> _openUrl(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open article.')),
        );
      }
    }
  }
}
