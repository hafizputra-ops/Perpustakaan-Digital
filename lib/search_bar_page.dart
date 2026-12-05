import 'package:flutter/material.dart';
import 'book_detail_page.dart';

class Book {
  final String title;
  final String author;
  final String category;
  final String image;
  final String description;

  Book({
    required this.title,
    required this.author,
    required this.category,
    required this.image,
    required this.description,
  });
}

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();

  final _allBooks = [
    Book(
      title: 'Buku Teknologi Informasi',
      author: 'Aminuddin',
      category: 'Teknologi',
      image: 'lib/buku_tekinfo.jpg',
      description: 'Buku ini membahas pengantar sistem dan teknologi informasi, perangkat keras, perangkat lunak, serta pemanfaatannya dalam dunia akademik dan industri modern.',
    ),
    Book(
      title: 'Buku Teknologi Mobile',
      author: 'Vera Septi Andrini',
      category: 'Teknologi',
      image: 'lib/buku_tekmob.jpg',
      description: 'Membahas konsep pengembangan aplikasi perangkat bergerak, desain antarmuka mobile, serta arsitektur pemrograman aplikasi modern.',
    ),
    Book(
      title: 'Buku Langkah Mahasiswa',
      author: 'Asmul Fauzi',
      category: 'Sains',
      image: 'lib/buku_mahasiswa.jpg',
      description: 'Panduan praktis bagi mahasiswa dalam merencanakan perkuliahan, manajemen waktu, pengembangan diri, serta persiapan menghadapi dunia kerja.',
    ),
    Book(
      title: 'Buku PAI',
      author: 'Nur Wahid',
      category: 'Sejarah',
      image: 'lib/buku_pai.jpg',
      description: 'Buku Pendidikan Agama Islam untuk perguruan tinggi yang mengulas nilai-nilai akidah, akhlak, syariah, serta penerapannya dalam kehidupan bermasyarakat.',
    ),
    Book(
      title: 'Buku Bahasa Indonesia',
      author: 'Casim',
      category: 'Fiksi',
      image: 'lib/buku_BI.jpg',
      description: 'Membahas kaidah tata bahasa Indonesia yang baik dan benar, penulisan karya ilmiah, penyusunan paragraf efektif, serta teknik presentasi akademik.',
    ),
    Book(
      title: 'Buku Pancasila',
      author: 'Winarno',
      category: 'Sejarah',
      image: 'lib/buku_pancasila.jpg',
      description: 'Menguraikan sejarah perumusan Pancasila, nilai-nilai filosofis dasar negara, serta implementasi Pancasila dalam kehidupan berbangsa dan bernegara.',
    ),
  ];

  var _searchResults = List.empty(growable: true);
  String _selectedCategory = 'Semua';

  @override
  void initState() {
    super.initState();
    _searchResults = _allBooks;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    setState(() {
      _searchResults = _allBooks.where((book) {
        final matchesQuery = book.title.toLowerCase().contains(query.toLowerCase()) ||
            book.author.toLowerCase().contains(query.toLowerCase());
        final matchesCategory =
            _selectedCategory == 'Semua' || book.category == _selectedCategory;

        return matchesQuery && matchesCategory;
      }).toList();
    });
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });
    _performSearch(_searchController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pencarian Buku'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(),
            const SizedBox(height: 16),
            _buildCategoryChips(),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Hasil Pencarian',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  '${_searchResults.length} Buku Ditemukan',
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _searchResults.isEmpty
                  ? _buildEmptyState()
                  : _buildSearchResultsList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      controller: _searchController,
      autofocus: true,
      onChanged: _performSearch,
      decoration: InputDecoration(
        hintText: 'Ketik judul buku atau nama penulis...',
        prefixIcon: const Icon(Icons.search, color: Colors.blue),
        suffixIcon: _searchController.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.clear, color: Colors.grey),
                onPressed: () {
                  _searchController.clear();
                  _performSearch('');
                },
              )
            : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.blue, width: 1.5),
        ),
      ),
    );
  }

  Widget _buildCategoryChips() {
    final categories = ['Semua', 'Teknologi', 'Sains', 'Fiksi', 'Sejarah'];
    return SizedBox(
      height: 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = _selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              label: Text(category),
              selected: isSelected,
              selectedColor: Colors.blue,
              backgroundColor: Colors.grey[200],
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              onSelected: (_) => _onCategorySelected(category),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchResultsList() {
    return ListView.builder(
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final book = _searchResults[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation: 1,
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: 48,
                height: 48,
                color: Colors.blue[50],
                child: Image.asset(
                  book.image,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            title: Text(
              book.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('${book.author} • ${book.category}'),
            trailing: const Icon(Icons.chevron_right, color: Colors.grey),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookDetailPage(
                    title: book.title,
                    author: book.author,
                    image: book.image,
                    description: book.description,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off_rounded, size: 70, color: Colors.grey[400]),
          const SizedBox(height: 12),
          const Text(
            'Buku Tidak Ditemukan',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
          ),
          const SizedBox(height: 4),
          const Text(
            'Coba periksa kata kunci atau ubah filter kategori.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}