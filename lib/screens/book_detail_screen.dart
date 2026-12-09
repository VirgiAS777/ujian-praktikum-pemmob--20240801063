import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/book.dart';

class BookDetailScreen extends StatefulWidget {
  final Book book;
  final Future<void> Function() onToggleRead;
  const BookDetailScreen({super.key, required this.book, required this.onToggleRead});

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final book = widget.book;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.bookDetail)),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(book.title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.person, color: Colors.teal), title: Text(l10n.author), subtitle: Text(book.author)),
            ListTile(contentPadding: EdgeInsets.zero, leading: Icon(book.isRead ? Icons.check_circle : Icons.pending, color: book.isRead ? Colors.teal : Colors.orange), title: Text(l10n.readingStatus), subtitle: Text(book.isRead ? l10n.read : l10n.notRead)),
            ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.map, color: Colors.teal), title: Text(l10n.location), subtitle: Text('Latitude: ${book.latitude}\nLongitude: ${book.longitude}')),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () async {
                  await widget.onToggleRead();
                  if (mounted) setState(() {});
                },
                icon: const Icon(Icons.sync),
                label: Text(book.isRead ? l10n.markAsUnread : l10n.markAsRead),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
