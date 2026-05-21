import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../../widgets/custom_appbar.dart';

import '../controllers/spell_controller.dart';
import '../widgets/spell_card.dart';

class SpellView extends GetView<SpellController> {
  const SpellView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff1e1e2c),
      appBar: const CustomAppBar(
        title: 'Magic Spells',
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        elevation: 10,
        onPressed: () {
          Get.toNamed(
            Routes.FAVORITE,
          );
        },
        child: const Icon(
          Icons.favorite,
          color: Colors.white,
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(
              color: Colors.amber,
            ),
          );
        }

        if (controller.spells.isEmpty) {
          return const Center(
            child: Text(
              'No Spells Found',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.spells.length,
          itemBuilder: (_, index) {
            final spell = controller.spells[index];

            return Padding(
              padding: const EdgeInsets.only(
                bottom: 16,
              ),
              child: SpellCard(
                spell: spell,
                isFavorite: controller.isFavorite(
                  spell.spell ?? '',
                ),
                onFavorite: () {
                  controller.toggleFavorite(
                    spell,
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
