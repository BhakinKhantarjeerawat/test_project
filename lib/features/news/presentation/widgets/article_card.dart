import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/extensions/datetime_extensions.dart';
import '../../../saved_articles/application/providers/saved_articles_providers.dart';
import '../../domain/entities/article.dart';

/// The main article viewer card.
///
/// Displays thumbnail (tappable), title, snippet, timestamp and a
/// save/unsave button. Drives no state itself — purely presentational.
class ArticleCard extends ConsumerWidget {
  const ArticleCard({super.key, required this.article});

  final Article article;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isSaved = ref.watch(isArticleSavedProvider(article.id));
    final savedController =
        ref.read(savedArticlesControllerProvider.notifier);

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── Thumbnail ──────────────────────────────────────────────────
          _ArticleThumbnail(
            url: article.thumbnailUrl,
            onTap: () => _openUrl(context, article.sourceUrl),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Source + Timestamp ────────────────────────────────
                Row(
                  children: [
                    if (article.sourceName != null) ...[
                      Icon(
                        Icons.source_rounded,
                        size: 14,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          article.sourceName!,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Expanded(
                      child: Text(
                        article.publishedAt.articleTimestamp,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // ── Title ────────────────────────────────────────────
                Text(
                  article.title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    height: 1.3,
                  ),
                ),

                const SizedBox(height: 8),

                // ── Snippet ─────────────────────────────────────────
                Text(
                  article.snippet,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 16),

                // ── Actions ─────────────────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: OutlinedButton.icon(
                        onPressed: () => _openUrl(context, article.sourceUrl),
                        icon: const Icon(Icons.open_in_new_rounded, size: 16),
                        label: const Text('Read full article'),
                      ),
                    ),
                    IconButton.filledTonal(
                      tooltip: isSaved ? 'Unsave article' : 'Save article',
                      icon: Icon(
                        isSaved
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        color: isSaved ? colorScheme.primary : null,
                      ),
                      onPressed: () {
                        if (isSaved) {
                          savedController.unsaveArticle(article.id);
                        } else {
                          savedController.saveArticle(article);
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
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

/// Thumbnail image with tap-to-open behaviour and graceful fallback.
class _ArticleThumbnail extends StatelessWidget {
  const _ArticleThumbnail({required this.url, required this.onTap});

  final String? url;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const height = 220.0;
    final colorScheme = Theme.of(context).colorScheme;

    if (url == null || url!.isEmpty) {
      return _PlaceholderImage(height: height, colorScheme: colorScheme);
    }

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          CachedNetworkImage(
            imageUrl: url!,
            height: height,
            width: double.infinity,
            fit: BoxFit.cover,
            placeholder: (_, __) => _PlaceholderImage(
              height: height,
              colorScheme: colorScheme,
              isLoading: true,
            ),
            errorWidget: (_, __, ___) => _PlaceholderImage(
              height: height,
              colorScheme: colorScheme,
            ),
          ),
          // Tap hint overlay
          Positioned(
            right: 8,
            bottom: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.touch_app_rounded, color: Colors.white, size: 14),
                  SizedBox(width: 4),
                  Text(
                    'Tap to read',
                    style: TextStyle(color: Colors.white, fontSize: 11),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaceholderImage extends StatelessWidget {
  const _PlaceholderImage({
    required this.height,
    required this.colorScheme,
    this.isLoading = false,
  });

  final double height;
  final ColorScheme colorScheme;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      color: colorScheme.surfaceContainerHighest,
      child: Center(
        child: isLoading
            ? CircularProgressIndicator.adaptive(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation(colorScheme.primary),
              )
            : Icon(
                Icons.image_not_supported_outlined,
                size: 48,
                color: colorScheme.outlineVariant,
              ),
      ),
    );
  }
}
