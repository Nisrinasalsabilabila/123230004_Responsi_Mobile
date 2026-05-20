import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/anime_model.dart';

class ApiService {
  static const String baseUrl = 'https://kitsu.io/api/edge/anime';

  Future<List<Anime>> fetchAllAnime() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl?page[limit]=20&page[offset]=0'),
      );
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final List dataList = jsonData['data'] ?? [];
        return dataList.map((e) => Anime.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      throw Exception('Gagal memuat list data anime');
    }
  }
}
