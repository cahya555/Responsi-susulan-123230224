import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../../data/services/sharedpref_service.dart';

class LoginController extends GetxController {
  final username = TextEditingController();
  final password = TextEditingController();

  void login() async {
    if (username.text.trim().length < 5) {
      Get.snackbar(
        'Validation Error',
        'Username minimal 5 karakter',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );

      return;
    }
    if (password.text.trim().isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Password tidak boleh kosong',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );

      return;
    }
    if (username.text == 'dapol' && password.text == '123230203') {
      await SharedPrefService.saveLogin();

      Get.snackbar(
        'Success',
        'Login berhasil',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );

      Get.offAllNamed(
        Routes.HOME,
      );
    } else {
      Get.snackbar(
        'Failed',
        'Username atau Password salah',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    }
  }

  @override
  void onClose() {
    username.dispose();
    password.dispose();
    super.onClose();
  }
}
