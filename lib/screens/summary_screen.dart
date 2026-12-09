import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/book.dart';

class SummaryScreen extends StatefulWidget {
  final List<Book> books;
  final Locale currentLocale;
  final ValueChanged<Locale> onChangeLocale;

  const SummaryScreen({
    super.key,
    required this.books,
    required this.currentLocale,
    required this.onChangeLocale,
  });

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  late String _selectedLanguage;

  @override
  void initState() {
    super.initState();
    _selectedLanguage = widget.currentLocale.languageCode;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final readCount = Book.countReadBooks(widget.books);
    final unreadCount = widget.books.length - readCount;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.summarySettings)),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Virgi Al Farizky Saputra', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  const Text('NIM: 20240801063 • Kategori: NIM Ganjil'),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatBox(label: l10n.totalBooks, value: '${widget.books.length}', color: Colors.teal),
                      _StatBox(label: l10n.read, value: '$readCount', color: Colors.green),
                      _StatBox(label: l10n.notRead, value: '$unreadCount', color: Colors.orange),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.language, color: Colors.teal),
              title: Text(l10n.language),
              trailing: SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'en', label: Text('EN')),
                  ButtonSegment(value: 'id', label: Text('ID')),
                ],
                selected: {_selectedLanguage},
                onSelectionChanged: (selection) {
                  final newLang = selection.first;
                  setState(() => _selectedLanguage = newLang);
                  widget.onChangeLocale(Locale(newLang));
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _StatBox({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
