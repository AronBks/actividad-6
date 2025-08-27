
import '../../features/books/data/models/book.dart';
import 'package:flutter/foundation.dart';

class FavoritesService {
  // En web, usamos una lista en memoria. En móvil/escritorio, puedes restaurar Hive.
  final List<Book> _favorites = [];

  Future<void> init() async {}

  List<Book> getAll() => List.unmodifiable(_favorites);

  bool isFavorite(String id) => _favorites.any((b) => b.id == id);

  Future<void> add(Book book) async {
    if (!isFavorite(book.id)) {
      _favorites.add(book);
    }
  }

  Future<void> remove(String id) async {
    _favorites.removeWhere((b) => b.id == id);
  }

  Stream<List<Book>> watchAll() async* {
    yield getAll();
  }
}
