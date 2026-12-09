// Book Catalog App - 20240801063
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'models/book.dart';
import 'services/api_service.dart';
import 'services/storage_service.dart';
import 'screens/splash_screen.dart';
import 'screens/catalog_screen.dart';

void main() => runApp(const BookCatalogApp());

class BookCatalogApp extends StatefulWidget {
  final List<Book>? initialBooksForTest;
  final bool skipSplashForTest;
  const BookCatalogApp({super.key, this.initialBooksForTest, this.skipSplashForTest = false});

  @override
  State<BookCatalogApp> createState() => _BookCatalogAppState();
}

class _BookCatalogAppState extends State<BookCatalogApp> {
  final GlobalKey<ScaffoldMessengerState> _scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();
  List<Book> _books = [];
  bool _isLoading = true;
  bool _isDarkMode = false;
  late bool _showSplash;
  Locale _locale = const Locale('en');

  @override
  void initState() {
    super.initState();
    _showSplash = !widget.skipSplashForTest;
    if (widget.initialBooksForTest != null) {
      _books = widget.initialBooksForTest!;
      _isLoading = false;
    } else {
      _initializeData();
    }
  }

  Future<void> _initializeData() async {
    setState(() => _isLoading = true);
    List<Book> storedBooks = await _storageService.loadBooks();
    if (storedBooks.isEmpty) {
      try {
        storedBooks = await _apiService.fetchInitialBooks();
        await _storageService.saveBooks(storedBooks);
      } catch (e) {
        _showSnackBar('Gagal memuat data API: $e');
      }
    }
    if (!mounted) return;
    setState(() {
      _books = storedBooks;
      _isLoading = false;
    });
  }

  void _showSnackBar(String message) {
    _scaffoldMessengerKey.currentState?.showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _handleAddBook(Book newBook) async {
    try { await _apiService.createBook(newBook); } catch (_) {}
    setState(() => _books.insert(0, newBook));
    await _storageService.saveBooks(_books);
    _showSnackBar('Buku berhasil ditambahkan');
  }

  Future<void> _handleDeleteBook(int id) async {
    try { await _apiService.deleteBook(id); } catch (_) {}
    setState(() => _books.removeWhere((b) => b.id == id));
    await _storageService.saveBooks(_books);
    _showSnackBar('Buku dihapus');
  }

  Future<void> _handleToggleRead(Book book) async {
    setState(() => book.isRead = !book.isRead);
    await _storageService.saveBooks(_books);
    _showSnackBar('Status baca diperbarui');
  }

  @override
  Widget build(BuildContext context) {
    final lightTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal, brightness: Brightness.light),
      appBarTheme: const AppBarTheme(backgroundColor: Colors.teal, foregroundColor: Colors.white),
    );
    final darkTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal, brightness: Brightness.dark),
    );
    return MaterialApp(
      scaffoldMessengerKey: _scaffoldMessengerKey,
      debugShowCheckedModeBanner: false,
      title: '20240801063 - Book Catalog',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      locale: _locale,
      supportedLocales: const [Locale('en'), Locale('id')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: _showSplash
          ? SplashScreen(onEnter: () => setState(() => _showSplash = false))
          : CatalogScreen(
              books: _books,
              isLoading: _isLoading,
              isDarkMode: _isDarkMode,
              currentLocale: _locale,
              onToggleTheme: () => setState(() => _isDarkMode = !_isDarkMode),
              onChangeLocale: (newLocale) => setState(() => _locale = newLocale),
              onAddBook: _handleAddBook,
              onDeleteBook: _handleDeleteBook,
              onToggleReadStatus: _handleToggleRead,
            ),
    );
  }
}
