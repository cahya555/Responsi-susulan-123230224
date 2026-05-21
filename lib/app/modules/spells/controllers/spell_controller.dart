import 'package:get/get.dart';
import 'package:hive/hive.dart';

import '../../../data/providers/api_provider.dart';
import '../models/spell_model.dart';

class SpellController extends GetxController {
  RxList<SpellModel> spells = <SpellModel>[].obs;

  var isLoading = true.obs;

  final Box favoriteBox = Hive.box(
    'favorite_spells',
  );

  @override
  void onInit() {
    super.onInit();

    loadSpells();
  }

  void loadSpells() async {
    try {
      isLoading(true);

      final data = await ApiProvider.getSpells();

      spells.value = data
          .map<SpellModel>(
            (e) => SpellModel.fromJson(e),
          )
          .toList();
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
      );
    } finally {
      isLoading(false);
    }
  }

  bool isFavorite(
    String spellName,
  ) {
    return favoriteBox.values.any(
      (e) => e['spell'] == spellName,
    );
  }

  void addFavorite(
    Map<String, dynamic> spell,
  ) {
    if (!isFavorite(spell['spell'])) {
      favoriteBox.add(spell);

      Get.snackbar(
        'Success',
        'Added to Favorite',
      );

      update();
    } else {
      Get.snackbar(
        'Info',
        'Already Favorite',
      );
    }
  }

  void toggleFavorite(
    SpellModel spell,
  ) {
    final index = favoriteBox.values.toList().indexWhere(
          (e) => e['spell'] == spell.spell,
        );

    if (index >= 0) {
      favoriteBox.deleteAt(index);

      Get.snackbar(
        'Deleted',
        'Removed from Favorite',
      );
    } else {
      favoriteBox.add({
        'spell': spell.spell,
        'use': spell.use,
      });

      Get.snackbar(
        'Success',
        'Added to Favorite',
      );
    }

    update();
  }
}
