import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

// ─── Table definitions ────────────────────────────────────────────────────

/// Stores user-bookmarked articles across app sessions.
class SavedArticles extends Table {
  @override
  String get tableName => 'saved_articles';

  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get snippet => text()();
  TextColumn get sourceUrl => text()();
  TextColumn get publishedAt => text()(); // ISO-8601 string
  TextColumn get endpoint => text()(); // NewsEndpoint.name
  TextColumn get thumbnailUrl => text().nullable()();
  TextColumn get sourceName => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Caches the last-fetched article list per endpoint.
/// One row per endpoint — identified by [endpointKey].
class NewsCaches extends Table {
  @override
  String get tableName => 'news_cache';

  TextColumn get endpointKey => text()(); // e.g. 'articles_latest'
  TextColumn get articlesJson => text()(); // JSON-encoded List<Article.toMap()>

  @override
  Set<Column> get primaryKey => {endpointKey};
}

// ─── Database ────────────────────────────────────────────────────────────

@DriftDatabase(tables: [SavedArticles, NewsCaches])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;
}

/// Opens (or creates) the SQLite file in the app's documents directory.
/// [LazyDatabase] defers the actual open until the first query — no
/// async work needed at app startup.
LazyDatabase openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(path.join(dbFolder.path, 'news_app.db'));
    return NativeDatabase.createInBackground(file);
  });
}

// ─── Riverpod provider ───────────────────────────────────────────────────

/// Singleton database provider — [ref.onDispose] closes the connection
/// when the provider scope is destroyed (e.g. during tests).
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase(openConnection());
  ref.onDispose(db.close);
  return db;
});
