import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/custom_appbar.dart';

import '../controllers/house_controller.dart';
import '../widgets/house_card.dart';

class HouseView extends GetView<HouseController> {
  const HouseView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xff1e1e2c,
      ),
      appBar: const CustomAppBar(
        title: 'Harry Potter Houses',
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(
              color: Colors.amber,
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(
            16,
          ),
          itemCount: controller.houses.length,
          itemBuilder: (_, index) {
            final house = controller.houses[index];
            final selectedHouse = controller.selectedHouseBox.get('house');
            final bool isSelected =
                selectedHouse != null && selectedHouse['house'] == house.house;
            return HouseCard(
              house: house,
              isSelected: isSelected,
              onTap: () {
                controller.selectHouse(
                  house,
                );
              },
            );
          },
        );
      }),
    );
  }
}
