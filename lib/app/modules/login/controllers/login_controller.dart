  import 'package:flutter/material.dart';
  import 'package:get/get.dart';

  import '../../../routes/app_routes.dart';
  import '../../../data/services/sharedpref_service.dart';

  class LoginController extends GetxController {

    final username = TextEditingController();
    final password = TextEditingController();

    void login() async {

      if (username.text == 'admin' &&
          password.text == '12345') {

        await SharedPrefService.saveLogin();

        Get.snackbar(
          'Success',
          'Login berhasil',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        Get.offAllNamed(Routes.CHARACTER);

      } else {

        Get.snackbar(
          'Failed',
          'Username atau Password salah',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    }
  }