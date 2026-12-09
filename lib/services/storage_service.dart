import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';
import '../models/book.dart';

class StorageService {
  static const String _fileName = 'books.json';
  static List<Book>? _webMemoryBooks;

  Future<File> _getLocalFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/$_fileName');
  }

  Future<List<Book>> loadBooks() async {
    if (kIsWeb) {
      _webMemoryBooks ??= _defaultSampleBooks();
      return List<Book>.from(_webMemoryBooks!);
    }

    try {
      final file = await _getLocalFile();
      if (!await file.exists()) {
        final defaults = _defaultSampleBooks();
        await saveBooks(defaults);
        return defaults;
      }
      final contents = await file.readAsString();
      if (contents.trim().isEmpty) return [];
      final List<dynamic> jsonList = jsonDecode(contents);
      return jsonList.map((e) => Book.fromJson(e)).toList();
    } catch (e) {
      return _defaultSampleBooks();
    }
  }

  Future<void> saveBooks(List<Book> books) async {
    if (kIsWeb) {
      _webMemoryBooks = List<Book>.from(books);
      return;
    }

    final file = await _getLocalFile();
    final jsonString = jsonEncode(books.map((e) => e.toJson()).toList());
    await file.writeAsString(jsonString);
  }

  List<Book> _defaultSampleBooks() {
    return [
      Book(
        id: 1,
        title: 'Clean Code',
        author: 'Robert C. Martin',
        isRead: true,
        latitude: -6.2088,
        longitude: 106.8456,
      ),
      Book(
        id: 2,
        title: 'Flutter in Action',
        author: 'Eric Windmill',
        isRead: false,
        latitude: -6.2442,
        longitude: 106.8006,
      ),
    ];
  }
}
