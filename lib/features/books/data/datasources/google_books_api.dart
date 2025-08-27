import 'package:dio/dio.dart';
import '../models/book.dart';
// Update the import path below to the correct location, for example:
import '../../../../core/errors/app_exception.dart';


class GoogleBooksApi {
  final Dio dio;
  final String baseUrl;

  GoogleBooksApi({
    Dio? dio,
    this.baseUrl = 'https://openlibrary.org',
  }) : dio = dio ?? Dio();

  Future<List<Book>> search(String query, {int startIndex = 0, int maxResults = 20}) async {
    try {
      final response = await dio.get(
        '$baseUrl/search.json',
        queryParameters: {
          'q': query,
          'limit': maxResults,
          'offset': startIndex,
        },
      );
      final docs = response.data['docs'] as List<dynamic>?;
      if (docs == null) return [];
      return docs.map((item) => _parseBook(item)).toList();
    } on DioException catch (e) {
      throw AppException.fromDio(e);
    } catch (e) {
      throw AppException(message: 'Error inesperado: $e');
    }
  }

  Future<Book> getById(String workKey) async {
    try {
      final response = await dio.get('$baseUrl$workKey.json');
      return _parseBookDetail(workKey, response.data);
    } on DioException catch (e) {
      throw AppException.fromDio(e);
    } catch (e) {
      throw AppException(message: 'Error inesperado: $e');
    }
  }

  Book _parseBook(Map<String, dynamic> item) {
    final coverId = item['cover_i'];
    return Book(
      id: item['key'] ?? '',
      title: item['title'] ?? 'Sin título',
      authors: (item['author_name'] as List<dynamic>? ?? ['Sin autor']).cast<String>(),
      publisher: '',
      publishedDate: '',
      description: '',
      categories: [],
      pageCount: 0,
      thumbnail: coverId != null ? 'https://covers.openlibrary.org/b/id/$coverId-M.jpg' : '',
      previewLink: '',
      language: item['language'] != null ? (item['language'] as List).join(', ') : '',
    );
  }

  Book _parseBookDetail(String key, Map<String, dynamic> item) {
    final coverId = item['covers'] != null && (item['covers'] as List).isNotEmpty ? item['covers'][0] : null;
    return Book(
      id: key,
      title: item['title'] ?? 'Sin título',
      authors: item['authors'] != null
          ? (item['authors'] as List).map((a) => a['name'] ?? 'Sin autor').cast<String>().toList()
          : ['Sin autor'],
      publisher: item['publishers'] != null ? (item['publishers'] as List).join(', ') : '',
      publishedDate: item['created']?['value'] ?? '',
      description: item['description'] is String
          ? item['description']
          : (item['description']?['value'] ?? 'Sin descripción'),
      categories: [],
      pageCount: item['number_of_pages'] ?? 0,
      thumbnail: coverId != null ? 'https://covers.openlibrary.org/b/id/$coverId-M.jpg' : '',
      previewLink: '',
      language: item['languages'] != null
          ? (item['languages'] as List).map((l) => l['key'] ?? '').join(', ')
          : '',
    );
  }
}
