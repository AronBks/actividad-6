import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/books_repository.dart';
import '../../data/models/book.dart';

class SearchState {
  final String query;
  final bool isLoading;
  final List<Book> results;
  final String? error;

  SearchState({
    this.query = '',
    this.isLoading = false,
    this.results = const [],
    this.error,
  });

  SearchState copyWith({
    String? query,
    bool? isLoading,
    List<Book>? results,
    String? error,
  }) {
    return SearchState(
      query: query ?? this.query,
      isLoading: isLoading ?? this.isLoading,
      results: results ?? this.results,
      error: error,
    );
  }
}

class SearchController extends StateNotifier<SearchState> {
  final BooksRepository repository;
  SearchController(this.repository) : super(SearchState());

  Future<void> search(String query) async {
    if (query.isEmpty) return;
    state = state.copyWith(isLoading: true, query: query, error: null);
    try {
      final results = await repository.search(query);
      state = state.copyWith(isLoading: false, results: results, error: null);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

final searchControllerProvider = StateNotifierProvider<SearchController, SearchState>((ref) {
  return SearchController(BooksRepository());
});
