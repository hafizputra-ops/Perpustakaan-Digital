import 'package:flutter/material.dart';
import 'book_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'Semua';

  final books = const [
    {
      'title': 'Buku Teknologi Informasi',
      'author': 'Aminuddin',
      'category': 'Teknologi',
      'image': 'lib/buku_tekinfo.jpg',
      'description': 'Buku ini membahas pengantar sistem dan teknologi informasi, perangkat keras, perangkat lunak, serta pemanfaatannya dalam dunia akademik dan industri modern.',
    },
    {
      'title': 'Buku Teknologi Mobile',
      'author': 'Vera Septi Andrini',
      'category': 'Teknologi',
      'image': 'lib/buku_tekmob.jpg',
      'description': 'Membahas konsep pengembangan aplikasi perangkat bergerak, desain antarmuka mobile, serta arsitektur pemrograman aplikasi modern.',
    },
    {
      'title': 'Buku Langkah Mahasiswa',
      'author': 'Asmul Fauzi',
      'category': 'Sains',
      'image': 'lib/buku_mahasiswa.jpg',
      'description': 'Panduan praktis bagi mahasiswa dalam merencanakan perkuliahan, manajemen waktu, pengembangan diri, serta persiapan menghadapi dunia kerja.',
    },
    {
      'title': 'Buku PAI',
      'author': 'Nur Wahid',
      'category': 'Sejarah',
      'image': 'lib/buku_pai.jpg',
      'description': 'Buku Pendidikan Agama Islam untuk perguruan tinggi yang mengulas nilai-nilai akidah, akhlak, syariah, serta penerapannya dalam kehidupan bermasyarakat.',
    },
    {
      'title': 'Buku Bahasa Indonesia',
      'author': 'Casim',
      'category': 'Fiksi',
      'image': 'lib/buku_BI.jpg',
      'description': 'Membahas kaidah tata bahasa Indonesia yang baik dan benar, penulisan karya ilmiah, penyusunan paragraf efektif, serta teknik presentasi akademik.',
    },
    {
      'title': 'Buku Pancasila',
      'author': 'Winarno',
      'category': 'Sejarah',
      'image': 'lib/buku_pancasila.jpg',
      'description': 'Menguraikan sejarah perumusan Pancasila, nilai-nilai filosofis dasar negara, serta implementasi Pancasila dalam kehidupan berbangsa dan bernegara.',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredBooks = books.where((book) {
      final title = book['title']!.toLowerCase();
      final author = book['author']!.toLowerCase();
      final category = book['category']!;
      final query = _searchQuery.toLowerCase();

      final matchesQuery = title.contains(query) || author.contains(query);
      final matchesCategory =
          _selectedCategory == 'Semua' || category == _selectedCategory;

      return matchesQuery && matchesCategory;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Perpustakaan Digital'),
        elevation: 0,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Cari judul buku atau penulis...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Kategori', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildCategoryChip('Semua'),
                  _buildCategoryChip('Teknologi'),
                  _buildCategoryChip('Sains'),
                  _buildCategoryChip('Fiksi'),
                  _buildCategoryChip('Sejarah'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('Buku Populer', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            filteredBooks.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: Text(
                        'Buku tidak ditemukan',
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    ),
                  )
                : GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: filteredBooks.length,
                    itemBuilder: (context, index) {
                      final book = filteredBooks[index];
                      return _buildBookCard(
                        context,
                        book['title']!,
                        book['author']!,
                        book['image']!,
                        book['description']!,
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label) {
    final isSelected = _selectedCategory == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategory = label;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        child: Chip(
          label: Text(label),
          backgroundColor: isSelected ? Colors.blue : Colors.grey[200],
          labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
        ),
      ),
    );
  }

  Widget _buildBookCard(
    BuildContext context,
    String title,
    String author,
    String imagePath,
    String description,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BookDetailPage(
              title: title,
              author: author,
              image: imagePath,
              description: description,
            ),
          ),
        );
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                color: Colors.blue[100],
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    author,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}