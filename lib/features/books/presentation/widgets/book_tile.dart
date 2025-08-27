import 'package:flutter/material.dart';
import '../../data/models/book.dart';
import 'package:cached_network_image/cached_network_image.dart';

class BookTile extends StatelessWidget {
  final Book book;
  final VoidCallback? onTap;
  final bool isFavorite;
  const BookTile({required this.book, this.onTap, this.isFavorite = false, super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: CachedNetworkImage(
        imageUrl: book.thumbnail ?? '',
        width: 48,
        height: 72,
        fit: BoxFit.cover,
        placeholder: (context, url) => const Icon(Icons.book, size: 48),
        errorWidget: (context, url, error) => const Icon(Icons.error, size: 48),
      ),
      title: Text(book.title),
      subtitle: Text(book.authors.isNotEmpty ? book.authors.join(', ') : 'Sin autor'),
      trailing: isFavorite ? const Icon(Icons.star, color: Colors.amber) : null,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      minVerticalPadding: 12,
    );
  }
}
