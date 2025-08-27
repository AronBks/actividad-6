import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/books_repository.dart';
import '../../data/models/book.dart';
import '../../../../services/favorites/favorites_service.dart';

class BookDetailState {
  final Book? book;
  final bool isLoading;
  final bool isFavorite;
  final String? error;

  BookDetailState({
    this.book,
    this.isLoading = false,
    this.isFavorite = false,
    this.error,
  });

  BookDetailState copyWith({
    Book? book,
    bool? isLoading,
    bool? isFavorite,
    String? error,
  }) {
    return BookDetailState(
      book: book ?? this.book,
      isLoading: isLoading ?? this.isLoading,
      isFavorite: isFavorite ?? this.isFavorite,
      error: error,
    );
  }
}

class BookDetailController extends StateNotifier<BookDetailState> {
  final BooksRepository repository;
  final FavoritesService favoritesService;
  BookDetailController(this.repository, this.favoritesService) : super(BookDetailState());

  Future<void> loadBook(String id) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final book = await repository.getById(id);
      final isFav = favoritesService.isFavorite(book.id);
      state = state.copyWith(book: book, isLoading: false, isFavorite: isFav);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> toggleFavorite() async {
    final book = state.book;
    if (book == null) return;
    if (state.isFavorite) {
      await favoritesService.remove(book.id);
      state = state.copyWith(isFavorite: false);
    } else {
      await favoritesService.add(book);
      state = state.copyWith(isFavorite: true);
    }
  }
}

final bookDetailControllerProvider = StateNotifierProvider<BookDetailController, BookDetailState>((ref) {
  return BookDetailController(BooksRepository(), FavoritesService());
});
