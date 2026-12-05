import 'package:flutter/material.dart';
import 'borrow_success_page.dart';

class BorrowProcessPage extends StatefulWidget {
  final String title;
  const BorrowProcessPage({super.key, required this.title});

  @override
  State<BorrowProcessPage> createState() => _BorrowProcessPageState();
}

class _BorrowProcessPageState extends State<BorrowProcessPage> {
  int _borrowDays = 7;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Peminjaman')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Judul Buku: ${widget.title}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text('Durasi Peminjaman:'),
            DropdownButton<int>(
              value: _borrowDays,
              isExpanded: true,
              items: const [
                DropdownMenuItem(value: 3, child: Text('3 Hari')),
                DropdownMenuItem(value: 7, child: Text('7 Hari')),
                DropdownMenuItem(value: 14, child: Text('14 Hari')),
              ],
              onChanged: (val) {
                if (val != null) setState(() => _borrowDays = val);
              },
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BorrowSuccessPage(
                        bookTitle: widget.title,
                        borrowDays: _borrowDays,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'KONFIRMASI PINJAM',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}