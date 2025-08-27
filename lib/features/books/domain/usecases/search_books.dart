import '../repositories/i_books_repository.dart';
import '../../data/models/book.dart';

class SearchBooks {
  final IBooksRepository repository;
  SearchBooks(this.repository);

  Future<List<Book>> call(String query, {int startIndex = 0, int maxResults = 20}) {
    return repository.search(query, startIndex: startIndex, maxResults: maxResults);
  }
}
