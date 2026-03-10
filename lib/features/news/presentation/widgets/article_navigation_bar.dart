import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers/news_providers.dart';
import '../../application/state/news_state.dart';

/// Bottom bar with Previous / Next navigation buttons and a position indicator.
class ArticleNavigationBar extends ConsumerWidget {
  const ArticleNavigationBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncState = ref.watch(articlesControllerProvider);
    final controller = ref.read(articlesControllerProvider.notifier);

    return asyncState.when(
      loading: () => const _NavBarShell(
        canGoBack: false,
        canGoForward: false,
        label: '',
        onPrevious: null,
        onNext: null,
      ),
      error: (_, __) => const SizedBox.shrink(),
      data: (NewsState state) => _NavBarShell(
        canGoBack: state.canGoBack,
        canGoForward: state.canGoForward,
        label: state.articles.isEmpty
            ? ''
            : '${state.currentIndex + 1} / ${state.total}',
        onPrevious: state.canGoBack ? controller.previous : null,
        onNext: state.canGoForward ? controller.next : null,
      ),
    );
  }
}

class _NavBarShell extends StatelessWidget {
  const _NavBarShell({
    required this.canGoBack,
    required this.canGoForward,
    required this.label,
    required this.onPrevious,
    required this.onNext,
  });

  final bool canGoBack;
  final bool canGoForward;
  final String label;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          top: BorderSide(color: colorScheme.outlineVariant, width: 0.5),
        ),
      ),
      // Three-part row: each button lives in an Expanded+Align so it keeps
      // its natural size while the Expanded absorbs any leftover space.
      // This prevents RenderFlex overflow on narrow screens (e.g. 320 px).
      child: Row(
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: FilledButton.tonalIcon(
                key: const Key('previous-article-button'),
                onPressed: onPrevious,
                icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 16),
                label: const Text('Previous'),
              ),
            ),
          ),
          if (label.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
            ),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: FilledButton.tonalIcon(
                key: const Key('next-article-button'),
                onPressed: onNext,
                icon: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                label: const Text('Next'),
                iconAlignment: IconAlignment.end,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
