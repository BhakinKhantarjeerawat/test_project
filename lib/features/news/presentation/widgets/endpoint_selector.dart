import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/providers/news_providers.dart';
import '../../domain/entities/news_endpoint.dart';

/// Horizontally scrollable row of filter chips — one per [NewsEndpoint].
/// Tapping a chip updates [selectedEndpointProvider], which automatically
/// triggers a new fetch via [ArticlesController.build].
class EndpointSelector extends ConsumerWidget {
  const EndpointSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedEndpointProvider);
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 48,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: NewsEndpoint.values.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final endpoint = NewsEndpoint.values[index];
          final isSelected = endpoint == selected;

          return FilterChip(
            label: Text(endpoint.displayName),
            selected: isSelected,
            onSelected: (_) {
              ref.read(selectedEndpointProvider.notifier).state = endpoint;
            },
            selectedColor: colorScheme.primaryContainer,
            checkmarkColor: colorScheme.onPrimaryContainer,
            labelStyle: TextStyle(
              color: isSelected
                  ? colorScheme.onPrimaryContainer
                  : colorScheme.onSurface,
              fontWeight:
                  isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          );
        },
      ),
    );
  }
}
