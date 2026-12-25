import 'package:flutter/material.dart';
import '../models/book.dart';

/// Detail: shows one book.
/// TODO(P5) receive the Book in the constructor · button "อ่านจบแล้ว" reports back to Home
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียด')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(book.title, textAlign: TextAlign.center),
            Text('${book.pages} หน้า'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('อ่านจบแล้ว'),
            ),
          ],
        ),
      ),
    );
  }
}
