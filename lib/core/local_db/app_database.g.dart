// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SavedArticlesTable extends SavedArticles
    with TableInfo<$SavedArticlesTable, SavedArticle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedArticlesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _snippetMeta =
      const VerificationMeta('snippet');
  @override
  late final GeneratedColumn<String> snippet = GeneratedColumn<String>(
      'snippet', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sourceUrlMeta =
      const VerificationMeta('sourceUrl');
  @override
  late final GeneratedColumn<String> sourceUrl = GeneratedColumn<String>(
      'source_url', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _publishedAtMeta =
      const VerificationMeta('publishedAt');
  @override
  late final GeneratedColumn<String> publishedAt = GeneratedColumn<String>(
      'published_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _endpointMeta =
      const VerificationMeta('endpoint');
  @override
  late final GeneratedColumn<String> endpoint = GeneratedColumn<String>(
      'endpoint', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _thumbnailUrlMeta =
      const VerificationMeta('thumbnailUrl');
  @override
  late final GeneratedColumn<String> thumbnailUrl = GeneratedColumn<String>(
      'thumbnail_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _sourceNameMeta =
      const VerificationMeta('sourceName');
  @override
  late final GeneratedColumn<String> sourceName = GeneratedColumn<String>(
      'source_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        snippet,
        sourceUrl,
        publishedAt,
        endpoint,
        thumbnailUrl,
        sourceName
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_articles';
  @override
  VerificationContext validateIntegrity(Insertable<SavedArticle> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('snippet')) {
      context.handle(_snippetMeta,
          snippet.isAcceptableOrUnknown(data['snippet']!, _snippetMeta));
    } else if (isInserting) {
      context.missing(_snippetMeta);
    }
    if (data.containsKey('source_url')) {
      context.handle(_sourceUrlMeta,
          sourceUrl.isAcceptableOrUnknown(data['source_url']!, _sourceUrlMeta));
    } else if (isInserting) {
      context.missing(_sourceUrlMeta);
    }
    if (data.containsKey('published_at')) {
      context.handle(
          _publishedAtMeta,
          publishedAt.isAcceptableOrUnknown(
              data['published_at']!, _publishedAtMeta));
    } else if (isInserting) {
      context.missing(_publishedAtMeta);
    }
    if (data.containsKey('endpoint')) {
      context.handle(_endpointMeta,
          endpoint.isAcceptableOrUnknown(data['endpoint']!, _endpointMeta));
    } else if (isInserting) {
      context.missing(_endpointMeta);
    }
    if (data.containsKey('thumbnail_url')) {
      context.handle(
          _thumbnailUrlMeta,
          thumbnailUrl.isAcceptableOrUnknown(
              data['thumbnail_url']!, _thumbnailUrlMeta));
    }
    if (data.containsKey('source_name')) {
      context.handle(
          _sourceNameMeta,
          sourceName.isAcceptableOrUnknown(
              data['source_name']!, _sourceNameMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavedArticle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedArticle(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      snippet: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}snippet'])!,
      sourceUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_url'])!,
      publishedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}published_at'])!,
      endpoint: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}endpoint'])!,
      thumbnailUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}thumbnail_url']),
      sourceName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_name']),
    );
  }

  @override
  $SavedArticlesTable createAlias(String alias) {
    return $SavedArticlesTable(attachedDatabase, alias);
  }
}

class SavedArticle extends DataClass implements Insertable<SavedArticle> {
  final String id;
  final String title;
  final String snippet;
  final String sourceUrl;
  final String publishedAt;
  final String endpoint;
  final String? thumbnailUrl;
  final String? sourceName;
  const SavedArticle(
      {required this.id,
      required this.title,
      required this.snippet,
      required this.sourceUrl,
      required this.publishedAt,
      required this.endpoint,
      this.thumbnailUrl,
      this.sourceName});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['snippet'] = Variable<String>(snippet);
    map['source_url'] = Variable<String>(sourceUrl);
    map['published_at'] = Variable<String>(publishedAt);
    map['endpoint'] = Variable<String>(endpoint);
    if (!nullToAbsent || thumbnailUrl != null) {
      map['thumbnail_url'] = Variable<String>(thumbnailUrl);
    }
    if (!nullToAbsent || sourceName != null) {
      map['source_name'] = Variable<String>(sourceName);
    }
    return map;
  }

  SavedArticlesCompanion toCompanion(bool nullToAbsent) {
    return SavedArticlesCompanion(
      id: Value(id),
      title: Value(title),
      snippet: Value(snippet),
      sourceUrl: Value(sourceUrl),
      publishedAt: Value(publishedAt),
      endpoint: Value(endpoint),
      thumbnailUrl: thumbnailUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(thumbnailUrl),
      sourceName: sourceName == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceName),
    );
  }

  factory SavedArticle.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedArticle(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      snippet: serializer.fromJson<String>(json['snippet']),
      sourceUrl: serializer.fromJson<String>(json['sourceUrl']),
      publishedAt: serializer.fromJson<String>(json['publishedAt']),
      endpoint: serializer.fromJson<String>(json['endpoint']),
      thumbnailUrl: serializer.fromJson<String?>(json['thumbnailUrl']),
      sourceName: serializer.fromJson<String?>(json['sourceName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'snippet': serializer.toJson<String>(snippet),
      'sourceUrl': serializer.toJson<String>(sourceUrl),
      'publishedAt': serializer.toJson<String>(publishedAt),
      'endpoint': serializer.toJson<String>(endpoint),
      'thumbnailUrl': serializer.toJson<String?>(thumbnailUrl),
      'sourceName': serializer.toJson<String?>(sourceName),
    };
  }

  SavedArticle copyWith(
          {String? id,
          String? title,
          String? snippet,
          String? sourceUrl,
          String? publishedAt,
          String? endpoint,
          Value<String?> thumbnailUrl = const Value.absent(),
          Value<String?> sourceName = const Value.absent()}) =>
      SavedArticle(
        id: id ?? this.id,
        title: title ?? this.title,
        snippet: snippet ?? this.snippet,
        sourceUrl: sourceUrl ?? this.sourceUrl,
        publishedAt: publishedAt ?? this.publishedAt,
        endpoint: endpoint ?? this.endpoint,
        thumbnailUrl:
            thumbnailUrl.present ? thumbnailUrl.value : this.thumbnailUrl,
        sourceName: sourceName.present ? sourceName.value : this.sourceName,
      );
  SavedArticle copyWithCompanion(SavedArticlesCompanion data) {
    return SavedArticle(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      snippet: data.snippet.present ? data.snippet.value : this.snippet,
      sourceUrl: data.sourceUrl.present ? data.sourceUrl.value : this.sourceUrl,
      publishedAt:
          data.publishedAt.present ? data.publishedAt.value : this.publishedAt,
      endpoint: data.endpoint.present ? data.endpoint.value : this.endpoint,
      thumbnailUrl: data.thumbnailUrl.present
          ? data.thumbnailUrl.value
          : this.thumbnailUrl,
      sourceName:
          data.sourceName.present ? data.sourceName.value : this.sourceName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedArticle(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('snippet: $snippet, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('publishedAt: $publishedAt, ')
          ..write('endpoint: $endpoint, ')
          ..write('thumbnailUrl: $thumbnailUrl, ')
          ..write('sourceName: $sourceName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, snippet, sourceUrl, publishedAt,
      endpoint, thumbnailUrl, sourceName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedArticle &&
          other.id == this.id &&
          other.title == this.title &&
          other.snippet == this.snippet &&
          other.sourceUrl == this.sourceUrl &&
          other.publishedAt == this.publishedAt &&
          other.endpoint == this.endpoint &&
          other.thumbnailUrl == this.thumbnailUrl &&
          other.sourceName == this.sourceName);
}

class SavedArticlesCompanion extends UpdateCompanion<SavedArticle> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> snippet;
  final Value<String> sourceUrl;
  final Value<String> publishedAt;
  final Value<String> endpoint;
  final Value<String?> thumbnailUrl;
  final Value<String?> sourceName;
  final Value<int> rowid;
  const SavedArticlesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.snippet = const Value.absent(),
    this.sourceUrl = const Value.absent(),
    this.publishedAt = const Value.absent(),
    this.endpoint = const Value.absent(),
    this.thumbnailUrl = const Value.absent(),
    this.sourceName = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SavedArticlesCompanion.insert({
    required String id,
    required String title,
    required String snippet,
    required String sourceUrl,
    required String publishedAt,
    required String endpoint,
    this.thumbnailUrl = const Value.absent(),
    this.sourceName = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        snippet = Value(snippet),
        sourceUrl = Value(sourceUrl),
        publishedAt = Value(publishedAt),
        endpoint = Value(endpoint);
  static Insertable<SavedArticle> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? snippet,
    Expression<String>? sourceUrl,
    Expression<String>? publishedAt,
    Expression<String>? endpoint,
    Expression<String>? thumbnailUrl,
    Expression<String>? sourceName,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (snippet != null) 'snippet': snippet,
      if (sourceUrl != null) 'source_url': sourceUrl,
      if (publishedAt != null) 'published_at': publishedAt,
      if (endpoint != null) 'endpoint': endpoint,
      if (thumbnailUrl != null) 'thumbnail_url': thumbnailUrl,
      if (sourceName != null) 'source_name': sourceName,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SavedArticlesCompanion copyWith(
      {Value<String>? id,
      Value<String>? title,
      Value<String>? snippet,
      Value<String>? sourceUrl,
      Value<String>? publishedAt,
      Value<String>? endpoint,
      Value<String?>? thumbnailUrl,
      Value<String?>? sourceName,
      Value<int>? rowid}) {
    return SavedArticlesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      snippet: snippet ?? this.snippet,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      publishedAt: publishedAt ?? this.publishedAt,
      endpoint: endpoint ?? this.endpoint,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      sourceName: sourceName ?? this.sourceName,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (snippet.present) {
      map['snippet'] = Variable<String>(snippet.value);
    }
    if (sourceUrl.present) {
      map['source_url'] = Variable<String>(sourceUrl.value);
    }
    if (publishedAt.present) {
      map['published_at'] = Variable<String>(publishedAt.value);
    }
    if (endpoint.present) {
      map['endpoint'] = Variable<String>(endpoint.value);
    }
    if (thumbnailUrl.present) {
      map['thumbnail_url'] = Variable<String>(thumbnailUrl.value);
    }
    if (sourceName.present) {
      map['source_name'] = Variable<String>(sourceName.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedArticlesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('snippet: $snippet, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('publishedAt: $publishedAt, ')
          ..write('endpoint: $endpoint, ')
          ..write('thumbnailUrl: $thumbnailUrl, ')
          ..write('sourceName: $sourceName, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NewsCachesTable extends NewsCaches
    with TableInfo<$NewsCachesTable, NewsCache> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NewsCachesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _endpointKeyMeta =
      const VerificationMeta('endpointKey');
  @override
  late final GeneratedColumn<String> endpointKey = GeneratedColumn<String>(
      'endpoint_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _articlesJsonMeta =
      const VerificationMeta('articlesJson');
  @override
  late final GeneratedColumn<String> articlesJson = GeneratedColumn<String>(
      'articles_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [endpointKey, articlesJson];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'news_cache';
  @override
  VerificationContext validateIntegrity(Insertable<NewsCache> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('endpoint_key')) {
      context.handle(
          _endpointKeyMeta,
          endpointKey.isAcceptableOrUnknown(
              data['endpoint_key']!, _endpointKeyMeta));
    } else if (isInserting) {
      context.missing(_endpointKeyMeta);
    }
    if (data.containsKey('articles_json')) {
      context.handle(
          _articlesJsonMeta,
          articlesJson.isAcceptableOrUnknown(
              data['articles_json']!, _articlesJsonMeta));
    } else if (isInserting) {
      context.missing(_articlesJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {endpointKey};
  @override
  NewsCache map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NewsCache(
      endpointKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}endpoint_key'])!,
      articlesJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}articles_json'])!,
    );
  }

  @override
  $NewsCachesTable createAlias(String alias) {
    return $NewsCachesTable(attachedDatabase, alias);
  }
}

class NewsCache extends DataClass implements Insertable<NewsCache> {
  final String endpointKey;
  final String articlesJson;
  const NewsCache({required this.endpointKey, required this.articlesJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['endpoint_key'] = Variable<String>(endpointKey);
    map['articles_json'] = Variable<String>(articlesJson);
    return map;
  }

  NewsCachesCompanion toCompanion(bool nullToAbsent) {
    return NewsCachesCompanion(
      endpointKey: Value(endpointKey),
      articlesJson: Value(articlesJson),
    );
  }

  factory NewsCache.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NewsCache(
      endpointKey: serializer.fromJson<String>(json['endpointKey']),
      articlesJson: serializer.fromJson<String>(json['articlesJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'endpointKey': serializer.toJson<String>(endpointKey),
      'articlesJson': serializer.toJson<String>(articlesJson),
    };
  }

  NewsCache copyWith({String? endpointKey, String? articlesJson}) => NewsCache(
        endpointKey: endpointKey ?? this.endpointKey,
        articlesJson: articlesJson ?? this.articlesJson,
      );
  NewsCache copyWithCompanion(NewsCachesCompanion data) {
    return NewsCache(
      endpointKey:
          data.endpointKey.present ? data.endpointKey.value : this.endpointKey,
      articlesJson: data.articlesJson.present
          ? data.articlesJson.value
          : this.articlesJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NewsCache(')
          ..write('endpointKey: $endpointKey, ')
          ..write('articlesJson: $articlesJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(endpointKey, articlesJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NewsCache &&
          other.endpointKey == this.endpointKey &&
          other.articlesJson == this.articlesJson);
}

class NewsCachesCompanion extends UpdateCompanion<NewsCache> {
  final Value<String> endpointKey;
  final Value<String> articlesJson;
  final Value<int> rowid;
  const NewsCachesCompanion({
    this.endpointKey = const Value.absent(),
    this.articlesJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NewsCachesCompanion.insert({
    required String endpointKey,
    required String articlesJson,
    this.rowid = const Value.absent(),
  })  : endpointKey = Value(endpointKey),
        articlesJson = Value(articlesJson);
  static Insertable<NewsCache> custom({
    Expression<String>? endpointKey,
    Expression<String>? articlesJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (endpointKey != null) 'endpoint_key': endpointKey,
      if (articlesJson != null) 'articles_json': articlesJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NewsCachesCompanion copyWith(
      {Value<String>? endpointKey,
      Value<String>? articlesJson,
      Value<int>? rowid}) {
    return NewsCachesCompanion(
      endpointKey: endpointKey ?? this.endpointKey,
      articlesJson: articlesJson ?? this.articlesJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (endpointKey.present) {
      map['endpoint_key'] = Variable<String>(endpointKey.value);
    }
    if (articlesJson.present) {
      map['articles_json'] = Variable<String>(articlesJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NewsCachesCompanion(')
          ..write('endpointKey: $endpointKey, ')
          ..write('articlesJson: $articlesJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SavedArticlesTable savedArticles = $SavedArticlesTable(this);
  late final $NewsCachesTable newsCaches = $NewsCachesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [savedArticles, newsCaches];
}

typedef $$SavedArticlesTableCreateCompanionBuilder = SavedArticlesCompanion
    Function({
  required String id,
  required String title,
  required String snippet,
  required String sourceUrl,
  required String publishedAt,
  required String endpoint,
  Value<String?> thumbnailUrl,
  Value<String?> sourceName,
  Value<int> rowid,
});
typedef $$SavedArticlesTableUpdateCompanionBuilder = SavedArticlesCompanion
    Function({
  Value<String> id,
  Value<String> title,
  Value<String> snippet,
  Value<String> sourceUrl,
  Value<String> publishedAt,
  Value<String> endpoint,
  Value<String?> thumbnailUrl,
  Value<String?> sourceName,
  Value<int> rowid,
});

class $$SavedArticlesTableFilterComposer
    extends Composer<_$AppDatabase, $SavedArticlesTable> {
  $$SavedArticlesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get snippet => $composableBuilder(
      column: $table.snippet, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceUrl => $composableBuilder(
      column: $table.sourceUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get publishedAt => $composableBuilder(
      column: $table.publishedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get endpoint => $composableBuilder(
      column: $table.endpoint, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get thumbnailUrl => $composableBuilder(
      column: $table.thumbnailUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceName => $composableBuilder(
      column: $table.sourceName, builder: (column) => ColumnFilters(column));
}

class $$SavedArticlesTableOrderingComposer
    extends Composer<_$AppDatabase, $SavedArticlesTable> {
  $$SavedArticlesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get snippet => $composableBuilder(
      column: $table.snippet, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceUrl => $composableBuilder(
      column: $table.sourceUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get publishedAt => $composableBuilder(
      column: $table.publishedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get endpoint => $composableBuilder(
      column: $table.endpoint, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get thumbnailUrl => $composableBuilder(
      column: $table.thumbnailUrl,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceName => $composableBuilder(
      column: $table.sourceName, builder: (column) => ColumnOrderings(column));
}

class $$SavedArticlesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavedArticlesTable> {
  $$SavedArticlesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get snippet =>
      $composableBuilder(column: $table.snippet, builder: (column) => column);

  GeneratedColumn<String> get sourceUrl =>
      $composableBuilder(column: $table.sourceUrl, builder: (column) => column);

  GeneratedColumn<String> get publishedAt => $composableBuilder(
      column: $table.publishedAt, builder: (column) => column);

  GeneratedColumn<String> get endpoint =>
      $composableBuilder(column: $table.endpoint, builder: (column) => column);

  GeneratedColumn<String> get thumbnailUrl => $composableBuilder(
      column: $table.thumbnailUrl, builder: (column) => column);

  GeneratedColumn<String> get sourceName => $composableBuilder(
      column: $table.sourceName, builder: (column) => column);
}

class $$SavedArticlesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SavedArticlesTable,
    SavedArticle,
    $$SavedArticlesTableFilterComposer,
    $$SavedArticlesTableOrderingComposer,
    $$SavedArticlesTableAnnotationComposer,
    $$SavedArticlesTableCreateCompanionBuilder,
    $$SavedArticlesTableUpdateCompanionBuilder,
    (
      SavedArticle,
      BaseReferences<_$AppDatabase, $SavedArticlesTable, SavedArticle>
    ),
    SavedArticle,
    PrefetchHooks Function()> {
  $$SavedArticlesTableTableManager(_$AppDatabase db, $SavedArticlesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedArticlesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedArticlesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedArticlesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> snippet = const Value.absent(),
            Value<String> sourceUrl = const Value.absent(),
            Value<String> publishedAt = const Value.absent(),
            Value<String> endpoint = const Value.absent(),
            Value<String?> thumbnailUrl = const Value.absent(),
            Value<String?> sourceName = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SavedArticlesCompanion(
            id: id,
            title: title,
            snippet: snippet,
            sourceUrl: sourceUrl,
            publishedAt: publishedAt,
            endpoint: endpoint,
            thumbnailUrl: thumbnailUrl,
            sourceName: sourceName,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String title,
            required String snippet,
            required String sourceUrl,
            required String publishedAt,
            required String endpoint,
            Value<String?> thumbnailUrl = const Value.absent(),
            Value<String?> sourceName = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SavedArticlesCompanion.insert(
            id: id,
            title: title,
            snippet: snippet,
            sourceUrl: sourceUrl,
            publishedAt: publishedAt,
            endpoint: endpoint,
            thumbnailUrl: thumbnailUrl,
            sourceName: sourceName,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SavedArticlesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SavedArticlesTable,
    SavedArticle,
    $$SavedArticlesTableFilterComposer,
    $$SavedArticlesTableOrderingComposer,
    $$SavedArticlesTableAnnotationComposer,
    $$SavedArticlesTableCreateCompanionBuilder,
    $$SavedArticlesTableUpdateCompanionBuilder,
    (
      SavedArticle,
      BaseReferences<_$AppDatabase, $SavedArticlesTable, SavedArticle>
    ),
    SavedArticle,
    PrefetchHooks Function()>;
typedef $$NewsCachesTableCreateCompanionBuilder = NewsCachesCompanion Function({
  required String endpointKey,
  required String articlesJson,
  Value<int> rowid,
});
typedef $$NewsCachesTableUpdateCompanionBuilder = NewsCachesCompanion Function({
  Value<String> endpointKey,
  Value<String> articlesJson,
  Value<int> rowid,
});

class $$NewsCachesTableFilterComposer
    extends Composer<_$AppDatabase, $NewsCachesTable> {
  $$NewsCachesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get endpointKey => $composableBuilder(
      column: $table.endpointKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get articlesJson => $composableBuilder(
      column: $table.articlesJson, builder: (column) => ColumnFilters(column));
}

class $$NewsCachesTableOrderingComposer
    extends Composer<_$AppDatabase, $NewsCachesTable> {
  $$NewsCachesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get endpointKey => $composableBuilder(
      column: $table.endpointKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get articlesJson => $composableBuilder(
      column: $table.articlesJson,
      builder: (column) => ColumnOrderings(column));
}

class $$NewsCachesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NewsCachesTable> {
  $$NewsCachesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get endpointKey => $composableBuilder(
      column: $table.endpointKey, builder: (column) => column);

  GeneratedColumn<String> get articlesJson => $composableBuilder(
      column: $table.articlesJson, builder: (column) => column);
}

class $$NewsCachesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NewsCachesTable,
    NewsCache,
    $$NewsCachesTableFilterComposer,
    $$NewsCachesTableOrderingComposer,
    $$NewsCachesTableAnnotationComposer,
    $$NewsCachesTableCreateCompanionBuilder,
    $$NewsCachesTableUpdateCompanionBuilder,
    (NewsCache, BaseReferences<_$AppDatabase, $NewsCachesTable, NewsCache>),
    NewsCache,
    PrefetchHooks Function()> {
  $$NewsCachesTableTableManager(_$AppDatabase db, $NewsCachesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NewsCachesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NewsCachesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NewsCachesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> endpointKey = const Value.absent(),
            Value<String> articlesJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              NewsCachesCompanion(
            endpointKey: endpointKey,
            articlesJson: articlesJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String endpointKey,
            required String articlesJson,
            Value<int> rowid = const Value.absent(),
          }) =>
              NewsCachesCompanion.insert(
            endpointKey: endpointKey,
            articlesJson: articlesJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$NewsCachesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $NewsCachesTable,
    NewsCache,
    $$NewsCachesTableFilterComposer,
    $$NewsCachesTableOrderingComposer,
    $$NewsCachesTableAnnotationComposer,
    $$NewsCachesTableCreateCompanionBuilder,
    $$NewsCachesTableUpdateCompanionBuilder,
    (NewsCache, BaseReferences<_$AppDatabase, $NewsCachesTable, NewsCache>),
    NewsCache,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SavedArticlesTableTableManager get savedArticles =>
      $$SavedArticlesTableTableManager(_db, _db.savedArticles);
  $$NewsCachesTableTableManager get newsCaches =>
      $$NewsCachesTableTableManager(_db, _db.newsCaches);
}
