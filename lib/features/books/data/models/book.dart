import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'book.freezed.dart';
part 'book.g.dart';

@freezed
@HiveType(typeId: 1)
class Book with _$Book {
  const factory Book({
    @HiveField(0) required String id,
    @HiveField(1) required String title,
    @HiveField(2) required List<String> authors,
    @HiveField(3) String? publisher,
    @HiveField(4) String? publishedDate,
    @HiveField(5) String? description,
    @HiveField(6) List<String>? categories,
    @HiveField(7) int? pageCount,
    @HiveField(8) String? thumbnail,
    @HiveField(9) String? previewLink,
    @HiveField(10) String? language,
  }) = _Book;

  factory Book.fromJson(Map<String, dynamic> json) => _$BookFromJson(json);
}

class BookAdapter extends TypeAdapter<Book> {
  @override
  final int typeId = 1;

  @override
  Book read(BinaryReader reader) {
    return Book(
      id: reader.readString(),
      title: reader.readString(),
      authors: reader.readList().cast<String>(),
      publisher: reader.readString(),
      publishedDate: reader.readString(),
      description: reader.readString(),
      categories: reader.readList().cast<String>(),
      pageCount: reader.readInt(),
      thumbnail: reader.readString(),
      previewLink: reader.readString(),
      language: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, Book obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.title);
    writer.writeList(obj.authors);
    writer.writeString(obj.publisher ?? '');
    writer.writeString(obj.publishedDate ?? '');
    writer.writeString(obj.description ?? '');
    writer.writeList(obj.categories ?? []);
    writer.writeInt(obj.pageCount ?? 0);
    writer.writeString(obj.thumbnail ?? '');
    writer.writeString(obj.previewLink ?? '');
    writer.writeString(obj.language ?? '');
  }
}
