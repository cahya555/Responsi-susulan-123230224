import 'package:get/get.dart';

import '../../../data/providers/api_provider.dart';
import '../models/book_model.dart';

class BookController extends GetxController {
  var isLoading = true.obs;

  var books = <BookModel>[].obs;

  @override
  void onInit() {
    fetchBooks();
    super.onInit();
  }

  void fetchBooks() async {
    try {
      isLoading(true);

      final data = await ApiProvider.getBooks();

      books.value = data
          .map<BookModel>(
            (e) => BookModel.fromJson(e),
          )
          .toList();
    } finally {
      isLoading(false);
    }
  }
}
