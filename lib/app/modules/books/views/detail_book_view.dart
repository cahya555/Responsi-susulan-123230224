import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/book_model.dart';

class DetailBookView extends StatelessWidget {
  const DetailBookView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final BookModel book = Get.arguments;

    return Scaffold(
      backgroundColor: const Color(
        0xff1e1e2c,
      ),
      appBar: AppBar(
        title: Text(
          book.title ?? '',
        ),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                book.cover ?? '',
                height: 350,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              book.title ?? '',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              "Original Title : ${book.originalTitle}",
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Release Date : ${book.releaseDate}",
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Description",
              style: TextStyle(
                color: Colors.amber,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              book.description ?? '',
              style: const TextStyle(
                color: Colors.white70,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
