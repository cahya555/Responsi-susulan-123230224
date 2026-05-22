import 'package:get/get.dart';
import 'package:hive/hive.dart';

import '../../../data/providers/api_provider.dart';
import '../models/house_model.dart';

class HouseController extends GetxController {
  RxList<HouseModel> houses = <HouseModel>[].obs;

  var isLoading = true.obs;
  final Box selectedHouseBox = Hive.box('selected_house');
  @override
  void onInit() {
    super.onInit();
    fetchHouses();
  }

  void fetchHouses() async {
    try {
      isLoading(true);
      final data = await ApiProvider.getHouses();
      houses.value = data
          .map<HouseModel>(
            (e) => HouseModel.fromJson(e),
          )
          .toList();
    } finally {
      isLoading(false);
    }
  }

  void selectHouse(
    HouseModel house,
  ) {
    selectedHouseBox.put(
      'house',
      {
        'house': house.house,
        'founder': house.founder,
        'emoji': house.emoji,
      },
    );

    Get.snackbar(
      'Success',
      '${house.house} selected',
    );
  }
}
