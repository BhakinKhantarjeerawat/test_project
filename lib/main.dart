import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';

/// Drift (SQLite) uses [LazyDatabase] — the file is opened on the first
/// query, not at startup. No async initialisation is needed here.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: App()));
}
