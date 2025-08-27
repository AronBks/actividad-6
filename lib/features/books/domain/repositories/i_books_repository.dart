import '../../data/models/book.dart';

abstract class IBooksRepository {
  Future<List<Book>> search(String query, {int startIndex, int maxResults});
  Future<Book> getById(String id);
}
