
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/book_detail_controller.dart';
import '../widgets/loading_state.dart';
import '../widgets/error_state.dart';
import 'package:cached_network_image/cached_network_image.dart';

class BookDetailPage extends ConsumerStatefulWidget {
  final String bookId;
  const BookDetailPage({required this.bookId, super.key});

  @override
  ConsumerState<BookDetailPage> createState() => _BookDetailPageState();
}

class _BookDetailPageState extends ConsumerState<BookDetailPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(bookDetailControllerProvider.notifier).loadBook(widget.bookId));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(bookDetailControllerProvider);
    if (state.isLoading) return const LoadingState();
    if (state.error != null) return ErrorState(message: state.error!, onRetry: () => ref.read(bookDetailControllerProvider.notifier).loadBook(widget.bookId));
    final book = state.book;
    if (book == null) return const ErrorState(message: 'Libro no encontrado');
    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CachedNetworkImage(
                imageUrl: book.thumbnail ?? '',
                width: 140,
                height: 210,
                fit: BoxFit.cover,
                placeholder: (context, url) => const Icon(Icons.book, size: 120),
                errorWidget: (context, url, error) => const Icon(Icons.error, size: 120),
              ),
            ),
            const SizedBox(height: 16),
            Text(book.title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text('Autor(es): ${book.authors.isNotEmpty ? book.authors.join(', ') : 'Sin autor'}'),
            if (book.publisher != null && book.publisher!.isNotEmpty)
              Text('Editorial: ${book.publisher}'),
            if (book.publishedDate != null && book.publishedDate!.isNotEmpty)
              Text('Publicado: ${book.publishedDate}'),
            if (book.pageCount != null && book.pageCount! > 0)
              Text('Páginas: ${book.pageCount}'),
            const SizedBox(height: 8),
            Text(book.description ?? 'Sin descripción'),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => ref.read(bookDetailControllerProvider.notifier).toggleFavorite(),
              icon: Icon(state.isFavorite ? Icons.star : Icons.star_border),
              label: Text(state.isFavorite ? 'Quitar de Favoritos' : 'Añadir a Favoritos'),
              style: ElevatedButton.styleFrom(minimumSize: const Size(48, 48)),
            ),
          ],
        ),
      ),
    );
  }
}
