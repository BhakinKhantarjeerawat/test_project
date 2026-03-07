import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialise Hive and open both boxes before the widget tree renders.
  // Boxes must be open so SavedArticlesController.build() can read
  // synchronously and NewsLocalDatasource can write without awaiting open().
  await Hive.initFlutter();
  await Future.wait([
    Hive.openBox<String>('saved_articles'),
    Hive.openBox<String>('news_cache'),
  ]);

  runApp(
    // ProviderScope is the root of the Riverpod container.
    const ProviderScope(child: App()),
  );
}
