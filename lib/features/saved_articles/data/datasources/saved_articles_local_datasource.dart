import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../news/domain/entities/article.dart';

/// Persists saved articles in a dedicated Hive box.
///
/// Articles are stored as JSON strings keyed by their article ID (URL).
/// Read operations are synchronous because the box is opened at app start.
class SavedArticlesLocalDatasource {
  static const String _boxName = 'saved_articles';

  Box<String> get _box => Hive.box<String>(_boxName);

  List<Article> getAll() {
    try {
      return _box.values
          .map((json) => Article.fromMap(
                jsonDecode(json) as Map<String, dynamic>,
              ))
          .toList()
          // Most recently saved first.
          .reversed
          .toList();
    } catch (e) {
      throw CacheException('Failed to load saved articles: $e');
    }
  }

  Future<void> save(Article article) async {
    try {
      await _box.put(article.id, jsonEncode(article.toMap()));
    } catch (e) {
      throw CacheException('Failed to save article: $e');
    }
  }

  Future<void> remove(String articleId) async {
    try {
      await _box.delete(articleId);
    } catch (e) {
      throw CacheException('Failed to remove article: $e');
    }
  }

  bool contains(String articleId) => _box.containsKey(articleId);
}
