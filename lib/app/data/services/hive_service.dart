import 'package:hive/hive.dart';

class HiveService {
  static Box favoriteBox = Hive.box('favorite_spells');

  static addFavorite(String key, Map<String, dynamic> data) {
    favoriteBox.put(key, data);
  }

  static removeFavorite(String key) {
    favoriteBox.delete(key);
  }

  static bool isFavorite(String key) {
    return favoriteBox.containsKey(key);
  }
}
