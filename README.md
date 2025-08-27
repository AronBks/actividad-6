# Book Finder

Buscador de Libros con Detalles y Favoritos usando Open Library API.

## Características

- Búsqueda de libros por título, autor, etc.
- Detalles completos de cada libro: portada, autores, descripción, editorial, fecha, páginas.
- Añadir y quitar libros de favoritos (persistencia local en móvil/escritorio, en memoria en web).
- Navegación entre búsqueda, detalles y favoritos.
- UI moderna y responsiva.
- Manejo de errores y estados de carga.

## Instalación y ejecución

1. Instala las dependencias:
	 ```sh
	 flutter pub get
	 ```

2. Genera los modelos:
	 ```sh
	 dart run build_runner build --delete-conflicting-outputs
	 ```

3. Ejecuta la app:
	 - En móvil/emulador:
		 ```sh
		 flutter run
		 ```
	 - En web (Edge, Chrome, etc.):
		 ```sh
		 flutter run -d edge
		 ```

## Notas

- En web, los favoritos se guardan solo en memoria (no persistentes).
- En móvil/escritorio, puedes usar Hive para persistencia real.
- La API utilizada es [Open Library](https://openlibrary.org/developers/api).

## Estructura de carpetas

```
lib/
	app/
		app.dart
		router.dart
		theme.dart
	core/
		errors/
			failures.dart
			app_exception.dart
		utils/
			debouncer.dart
	features/books/
		data/
			datasources/google_books_api.dart
			models/book.dart
			repositories/books_repository.dart
		domain/
			repositories/i_books_repository.dart
			usecases/search_books.dart
			usecases/get_book_by_id.dart
		presentation/
			controllers/
				search_controller.dart
				book_detail_controller.dart
				favorites_controller.dart
			pages/
				search_page.dart
				book_detail_page.dart
				favorites_page.dart
			widgets/
				book_tile.dart
				empty_state.dart
				error_state.dart
				loading_state.dart
	services/favorites/favorites_service.dart
	main.dart
```

## Licencia

MIT
