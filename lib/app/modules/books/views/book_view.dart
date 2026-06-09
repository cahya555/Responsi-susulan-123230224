import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../../widgets/custom_appbar.dart';

import '../controllers/book_controller.dart';
import '../widgets/book_card.dart';

class BookView extends GetView<BookController> {
  const BookView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xff1e1e2c,
      ),
      appBar: const CustomAppBar(
        title: 'Harry Potter Books',
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: () {
          Get.toNamed(
            Routes.SPELL,
          );
        },
        child: const Icon(
          Icons.auto_fix_high,
          color: Colors.white,
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.books.length,
          itemBuilder: (_, index) {
            final book = controller.books[index];

            return Padding(
              padding: const EdgeInsets.only(
                bottom: 16,
              ),
              child: BookCard(
                book: book,
                onTap: () {
                  Get.toNamed(
                    Routes.DETAIL_BOOK,
                    arguments: book,
                  );
                },
              ),
            );
          },
        );
      }),
    );
  }
}
