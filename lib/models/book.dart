class Book {
  final int id;
  final String title;
  final String author;
  bool isRead;
  final double latitude;
  final double longitude;

  Book({required this.id, required this.title, required this.author, this.isRead = false, this.latitude = 0.0, this.longitude = 0.0});

  factory Book.fromJson(Map<String, dynamic> json) {
    final String parsedAuthor = json['author'] ?? (json['userId'] != null ? 'Penulis Demo ${json['userId']}' : 'Penulis Demo 1');
    return Book(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      title: json['title']?.toString() ?? 'Untitled',
      author: parsedAuthor,
      isRead: json['isRead'] ?? false,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'title': title, 'author': author, 'isRead': isRead, 'latitude': latitude, 'longitude': longitude};
  static int countReadBooks(List<Book> books) => books.where((b) => b.isRead).length;
}
