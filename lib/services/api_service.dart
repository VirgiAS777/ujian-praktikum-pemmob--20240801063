import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/posts';
  static const String studentNim = '20240801063';

  Future<List<Book>> fetchInitialBooks() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl?_limit=5'))
          .timeout(const Duration(seconds: 3));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((item) => Book.fromJson(item)).toList();
      }
    } catch (_) {}
    throw Exception('Gagal mengambil data awal');
  }

  Future<Book> createBook(Book book) async {
    final payload = {
      'title': book.title,
      'author': book.author,
      'body': 'Catatan Perolehan Buku - NIM: $studentNim',
      'latitude': book.latitude,
      'longitude': book.longitude,
      'userId': 1,
    };
    try {
      final response = await http
          .post(
            Uri.parse(baseUrl),
            headers: {'Content-Type': 'application/json; charset=UTF-8'},
            body: jsonEncode(payload),
          )
          .timeout(const Duration(seconds: 3));
      if (response.statusCode == 201 || response.statusCode == 200) return book;
    } catch (_) {
      // Fallback jika koneksi internet lambat/offline agar penyimpanan lokal tetap berjalan
    }
    return book;
  }

  Future<void> deleteBook(int id) async {
    try {
      await http
          .delete(Uri.parse('$baseUrl/$id'))
          .timeout(const Duration(seconds: 3));
    } catch (_) {}
  }
}
