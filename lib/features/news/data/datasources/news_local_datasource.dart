import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/errors/app_exception.dart';
import '../../domain/entities/article.dart';
import '../../domain/entities/news_endpoint.dart';

/// Reads and writes cached news articles using Hive.
///
/// Articles are serialised as JSON strings (no type-adapter code-gen needed).
/// The cache key is derived from the [NewsEndpoint] so each endpoint has its
/// own cache slot.
class NewsLocalDatasource {
  static const String _boxName = 'news_cache';

  Box<String> get _box => Hive.box<String>(_boxName);

  Future<void> cacheArticles(
    NewsEndpoint endpoint,
    List<Article> articles,
  ) async {
    try {
      final key = _cacheKey(endpoint);
      final json = jsonEncode(articles.map((a) => a.toMap()).toList());
      await _box.put(key, json);
    } catch (e) {
      // Cache write failures are non-fatal — log and continue.
      assert(() {
        // ignore: avoid_print
        print('[NewsLocalDatasource] cache write failed: $e');
        return true;
      }());
    }
  }

  List<Article> getCachedArticles(NewsEndpoint endpoint) {
    try {
      final json = _box.get(_cacheKey(endpoint));
      if (json == null) return [];
      final list = jsonDecode(json) as List<dynamic>;
      return list
          .whereType<Map<String, dynamic>>()
          .map(Article.fromMap)
          .toList();
    } catch (e) {
      throw CacheException('Failed to read cached articles: $e');
    }
  }

  String _cacheKey(NewsEndpoint endpoint) => 'articles_${endpoint.name}';
}
