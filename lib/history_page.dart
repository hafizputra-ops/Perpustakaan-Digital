import 'package:flutter/material.dart';
import 'return_book_page.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final borrowedBooks = [
      {
        'title': 'Buku Teknologi Informasi',
        'image': 'lib/buku_tekinfo.jpg',
      },
      {
        'title': 'Buku Teknologi Mobile',
        'image': 'lib/buku_tekmob.jpg',
      },
      {
        'title': 'Buku Langkah Mahasiswa',
        'image': 'lib/buku_mahasiswa.jpg',
      },
      {
        'title': 'Buku PAI',
        'image': 'lib/buku_pai.jpg',
      },
      {
        'title': 'Buku Bahasa Indonesia',
        'image': 'lib/buku_BI.jpg',
      },
      {
        'title': 'Buku Pancasila',
        'image': 'lib/buku_pancasila.jpg',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Peminjaman')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: borrowedBooks.length,
        itemBuilder: (context, index) {
          final book = borrowedBooks[index];
          final bookTitle = book['title']!;
          final bookImage = book['image']!;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 45,
                    height: 60,
                    color: Colors.blue[50],
                    child: Image.asset(
                      bookImage,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                title: Text(
                  bookTitle,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                trailing: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ReturnBookPage(bookTitle: bookTitle),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Kembalikan', style: TextStyle(fontSize: 12)),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}