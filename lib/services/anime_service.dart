import 'package:api/models/anime.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AnimeService {

  static const url = 'https://api.tenrai.org/v1/anime/';

  // Metodo per recuperare la lista degli anime
  Future<List<Anime>> fetchAnimeList() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['data'] as List;
      return data.map((json) => Anime.fromJson(json)).toList();
    } 
    else {
      throw Exception('Failed to load anime list');
    }    
  }

}