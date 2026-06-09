import 'package:get/get.dart';

import '../modules/login/views/login_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/characters/views/character_view.dart';
import '../modules/characters/views/detail_character_view.dart';
import '../modules/characters/bindings/character_binding.dart';
import '../modules/house/views/house_view.dart';
import '../modules/house/bindings/house_binding.dart';
import '../modules/spells/views/spell_view.dart';
import '../modules/spells/views/favorite_spell_view.dart';
import '../modules/spells/bindings/spell_binding.dart';
import '../modules/profile/views/profile_view.dart';
import '../modules/splash/views/splash_view.dart';
import '../modules/books/bindings/book_binding.dart';
import '../modules/books/views/book_view.dart';
import '../modules/books/views/detail_book_view.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.SPLASH,
      page: () => const SplashView(),
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.CHARACTER,
      page: () => const CharacterView(),
      binding: CharacterBinding(),
    ),
    GetPage(
      name: Routes.DETAIL_CHARACTER,
      page: () => const DetailCharacterView(),
    ),
    GetPage(
      name: Routes.SPELL,
      page: () => const SpellView(),
      binding: SpellBinding(),
    ),
    GetPage(
      name: Routes.FAVORITE,
      page: () => const FavoriteSpellView(),
      binding: SpellBinding(),
    ),
    GetPage(
      name: Routes.HOME,
      page: () => const HomeView(),
    ),
    GetPage(
      name: Routes.HOUSE,
      page: () => const HouseView(),
      binding: HouseBinding(),
    ),
    GetPage(
      name: Routes.PROFILE,
      page: () => const ProfileView(),
    ),
    GetPage(
      name: Routes.BOOK,
      page: () => const BookView(),
      binding: BookBinding(),
    ),
    GetPage(
      name: Routes.DETAIL_BOOK,
      page: () => const DetailBookView(),
    ),
  ];
}
