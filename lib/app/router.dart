import 'package:go_router/go_router.dart';
import '../features/books/presentation/pages/search_page.dart';
import '../features/books/presentation/pages/book_detail_page.dart';
import '../features/books/presentation/pages/favorites_page.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: 'search',
      builder: (context, state) => const SearchPage(),
    ),
    GoRoute(
      path: '/book/:key(.*)',
      name: 'bookDetail',
      builder: (context, state) {
        final key = state.pathParameters['key'] ?? '';
        return BookDetailPage(bookId: '/'+key);
      },
    ),
    GoRoute(
      path: '/favorites',
      name: 'favorites',
      builder: (context, state) => const FavoritesPage(),
    ),
  ],
);
