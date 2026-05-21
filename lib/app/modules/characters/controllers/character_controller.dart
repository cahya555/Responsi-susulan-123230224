import 'package:get/get.dart';

import '../../../data/providers/api_provider.dart';
import '../models/character_model.dart';

class CharacterController extends GetxController {

  var isLoading = true.obs;

  var characters = <CharacterModel>[].obs;

  @override
  void onInit() {
    fetchCharacters();
    super.onInit();
  }

  void fetchCharacters() async {

    try {

      isLoading(true);

      final data = await ApiProvider.getCharacters();

      characters.value = data
          .map((e) => CharacterModel.fromJson(e))
          .toList();

    } finally {

      isLoading(false);
    }
  }
}