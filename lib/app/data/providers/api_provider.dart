import 'package:dio/dio.dart';

class ApiProvider {
  static final Dio dio = Dio();

  static Future<List<dynamic>> getCharacters() async {
    final response = await dio.get(
      'https://potterapi-fedeperin.vercel.app/en/characters',
    );

    return response.data;
  }

  static Future<List<dynamic>> getSpells() async {
    final response = await dio.get(
      'https://potterapi-fedeperin.vercel.app/en/spells',
    );

    return response.data;
  }

  static Future<List<dynamic>> getHouses() async {
    final response = await dio.get(
      'https://potterapi-fedeperin.vercel.app/en/houses',
    );

    return response.data;
  }

  static Future<List<dynamic>> getBooks() async {
    final response = await dio.get(
      'https://potterapi-fedeperin.vercel.app/en/books',
    );

    return response.data;
  }
}
