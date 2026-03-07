import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/news/presentation/screens/news_screen.dart';
import '../features/saved_articles/presentation/screens/saved_articles_screen.dart';

/// Named route constants — avoids raw string duplication throughout the app.
abstract final class AppRoutes {
  static const news = '/';
  static const savedArticles = '/saved';
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.news,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: AppRoutes.news,
        builder: (context, state) => const NewsScreen(),
        routes: [
          GoRoute(
            path: 'saved',
            builder: (context, state) => const SavedArticlesScreen(),
          ),
        ],
      ),
    ],
  );
});
