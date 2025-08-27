import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/book.dart';
import '../../../../services/favorites/favorites_service.dart';
import 'dart:async';

class FavoritesController extends StateNotifier<AsyncValue<List<Book>>> {
  final FavoritesService service;
  StreamSubscription<List<Book>>? _subscription;

  FavoritesController(this.service) : super(const AsyncValue.loading()) {
    _init();
  }

  void _init() {
    service.init().then((_) {
      _subscription = service.watchAll().listen((books) {
        state = AsyncValue.data(books);
      });
      state = AsyncValue.data(service.getAll());
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}

final favoritesControllerProvider = StateNotifierProvider<FavoritesController, AsyncValue<List<Book>>>((ref) {
  return FavoritesController(FavoritesService());
});
