import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/app.dart';
// ...existing code...

import 'services/favorites/favorites_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Solo inicializa Hive si no es web
  // await Hive.initFlutter();
  // Hive.registerAdapter(BookAdapter());
  await FavoritesService().init();
  runApp(const ProviderScope(child: App()));
}
