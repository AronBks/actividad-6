import '../datasources/google_books_api.dart';
import '../models/book.dart';
import '../../domain/repositories/i_books_repository.dart';

class BooksRepository implements IBooksRepository {
  final GoogleBooksApi api;

  BooksRepository({GoogleBooksApi? api}) : api = api ?? GoogleBooksApi();

  @override
  Future<List<Book>> search(String query, {int startIndex = 0, int maxResults = 20}) async {
    return await api.search(query, startIndex: startIndex, maxResults: maxResults);
  }

  @override
  Future<Book> getById(String id) async {
    return await api.getById(id);
  }
}
