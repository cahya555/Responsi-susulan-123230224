import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/custom_appbar.dart';
import '../../../routes/app_routes.dart';

import '../controllers/character_controller.dart';
import '../widgets/character_card.dart';

class CharacterView extends GetView<CharacterController> {
  const CharacterView({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(
        0xff1e1e2c,
      ),

      appBar: const CustomAppBar(
        title: 'Harry Potter Characters',
      ),

      floatingActionButton:
          FloatingActionButton(

        backgroundColor:
            Colors.deepPurple,

        elevation: 8,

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

            child:
                CircularProgressIndicator(
              color: Colors.amber,
            ),
          );
        }

        return ListView.builder(

          padding: const EdgeInsets.all(16),

          itemCount:
              controller.characters.length,

          itemBuilder: (_, index) {

            final character =
                controller.characters[index];

            return Padding(

              padding: const EdgeInsets.only(
                bottom: 16,
              ),

              child: CharacterCard(

                character: character,

                onTap: () {

                  Get.toNamed(

                    Routes.DETAIL_CHARACTER,

                    arguments: character,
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