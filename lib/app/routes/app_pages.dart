import 'package:get/get.dart';

import '../modules/login/views/login_view.dart';
import '../modules/login/bindings/login_binding.dart';

import '../modules/characters/views/character_view.dart';
import '../modules/characters/views/detail_character_view.dart';
import '../modules/characters/bindings/character_binding.dart';

import '../modules/spells/views/spell_view.dart';
import '../modules/spells/views/favorite_spell_view.dart';
import '../modules/spells/bindings/spell_binding.dart';

import '../modules/splash/views/splash_view.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.SPLASH,
      page: () => const SplashView(),
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () =>  LoginView(),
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
  ];
}
