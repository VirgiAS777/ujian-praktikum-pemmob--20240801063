import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/book.dart';
import 'add_book_screen.dart';
import 'book_detail_screen.dart';
import 'summary_screen.dart';

class CatalogScreen extends StatelessWidget {
  final List<Book> books;
  final bool isLoading;
  final bool isDarkMode;
  final Locale currentLocale;
  final VoidCallback onToggleTheme;
  final ValueChanged<Locale> onChangeLocale;
  final Future<void> Function(Book) onAddBook;
  final Future<void> Function(int) onDeleteBook;
  final Future<void> Function(Book) onToggleReadStatus;

  const CatalogScreen({
    super.key,
    required this.books,
    required this.isLoading,
    required this.isDarkMode,
    required this.currentLocale,
    required this.onToggleTheme,
    required this.onChangeLocale,
    required this.onAddBook,
    required this.onDeleteBook,
    required this.onToggleReadStatus,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text('20240801063 - ${l10n.bookCatalog}'),
        actions: [
          IconButton(tooltip: l10n.darkMode, icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode), onPressed: onToggleTheme),
          IconButton(
            tooltip: l10n.summarySettings,
            icon: const Icon(Icons.analytics_outlined),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SummaryScreen(books: books, currentLocale: currentLocale, onChangeLocale: onChangeLocale))),
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : books.isEmpty
              ? Center(child: Text(l10n.bookCatalog))
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: books.length,
                  itemBuilder: (context, index) {
                    final book = books[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        leading: CircleAvatar(backgroundColor: book.isRead ? Colors.teal : Colors.orange, child: Icon(book.isRead ? Icons.check : Icons.book, color: Colors.white)),
                        title: Text(book.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('${book.author} • ${book.isRead ? l10n.read : l10n.notRead}'),
                        trailing: IconButton(tooltip: l10n.delete, icon: const Icon(Icons.delete_outline, color: Colors.red), onPressed: () => onDeleteBook(book.id)),
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BookDetailScreen(book: book, onToggleRead: () => onToggleReadStatus(book)))),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AddBookScreen(onSave: onAddBook))),
        icon: const Icon(Icons.add),
        label: Text(l10n.addBook),
      ),
    );
  }
}
