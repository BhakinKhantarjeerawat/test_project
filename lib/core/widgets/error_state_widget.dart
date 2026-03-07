import 'package:flutter/material.dart';

import '../errors/app_exception.dart';

/// Displays a user-friendly error message with an optional retry action.
class ErrorStateWidget extends StatelessWidget {
  const ErrorStateWidget({
    super.key,
    required this.error,
    this.onRetry,
  });

  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (icon, title, subtitle) = _resolveContent(error);

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: theme.colorScheme.error),
            const SizedBox(height: 16),
            Text(
              title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  (IconData, String, String) _resolveContent(Object error) {
    return switch (error) {
      RateLimitException e => (
          Icons.hourglass_empty_rounded,
          'Daily limit reached',
          e.message,
        ),
      NetworkException e => (
          Icons.wifi_off_rounded,
          'No connection',
          e.message,
        ),
      ApiException e => (
          Icons.cloud_off_rounded,
          'Service error',
          e.message,
        ),
      _ => (
          Icons.error_outline_rounded,
          'Something went wrong',
          error is AppException
              ? error.message
              : 'An unexpected error occurred. Please try again.',
        ),
    };
  }
}
