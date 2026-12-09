import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum/models/book.dart';
import 'package:ujian_praktikum/main.dart';

void main() {
  group('1. Unit Test Model (Book.fromJson)', () {
    test('Konversi JSON API ke objek Book beserta nilai default', () {
      final apiJson = {'userId': 2, 'id': 10, 'title': 'Clean Architecture', 'body': 'Sample body'};
      final book = Book.fromJson(apiJson);
      expect(book.id, 10);
      expect(book.title, 'Clean Architecture');
      expect(book.author, 'Penulis Demo 2');
      expect(book.isRead, false);
      expect(book.latitude, 0.0);
      expect(book.longitude, 0.0);
    });
  });

  group('2. Unit Test Logika Status Baca', () {
    test('Perubahan status isRead dan perhitungan jumlah buku sudah dibaca', () {
      final books = [
        Book(id: 1, title: 'Buku A', author: 'Penulis A', isRead: false),
        Book(id: 2, title: 'Buku B', author: 'Penulis B', isRead: false),
        Book(id: 3, title: 'Buku C', author: 'Penulis C', isRead: true),
      ];
      expect(Book.countReadBooks(books), 1);
      books[0].isRead = true;
      expect(books[0].isRead, true);
      expect(Book.countReadBooks(books), 2);
    });
  });

  group('3. Widget Test Antarmuka Halaman Utama', () {
    testWidgets('Menampilkan NIM di AppBar dan tombol Add Book', (WidgetTester tester) async {
      final dummyBooks = [Book(id: 1, title: 'Flutter Praktikum', author: 'Virgi', isRead: false)];
      await tester.pumpWidget(BookCatalogApp(initialBooksForTest: dummyBooks, skipSplashForTest: true));
      await tester.pumpAndSettle();
      expect(find.textContaining('20240801063'), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);
      expect(find.text('Add Book'), findsOneWidget);
    });
  });
}
