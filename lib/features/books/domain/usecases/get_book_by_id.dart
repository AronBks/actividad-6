import '../repositories/i_books_repository.dart';
import '../../data/models/book.dart';

class GetBookById {
  final IBooksRepository repository;
  GetBookById(this.repository);

  Future<Book> call(String id) {
    return repository.getById(id);
  }
}
