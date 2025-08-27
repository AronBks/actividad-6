import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/favorites_controller.dart';
import '../widgets/book_tile.dart';
import '../widgets/empty_state.dart';
import '../widgets/loading_state.dart';
import 'package:go_router/go_router.dart';

class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(favoritesControllerProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: state.when(
        loading: () => const LoadingState(),
        error: (e, _) => EmptyState(message: 'Error: $e'),
        data: (books) {
          if (books.isEmpty) {
            return EmptyState(
              message: 'No tienes favoritos',
              onAction: () => context.go('/'),
              actionText: 'Buscar libros',
            );
          }
          return ListView.separated(
            itemCount: books.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, index) {
              final book = books[index];
              return BookTile(
                book: book,
                onTap: () => context.push('/book${book.id}'),
                isFavorite: true,
              );
            },
          );
        },
      ),
    );
  }
}
