import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category_model.dart';
import '../models/item_model.dart';

class ApiService {
  static const _host = 'api.themoviedb.org';
  static const _apiKey = String.fromEnvironment('TMDB_API_KEY');

  Future<Map<String, dynamic>> _get(String path,
      [Map<String, String> query = const {}]) async {
    final uri = Uri.https(_host, '/3$path', {'api_key': _apiKey, ...query});
    final response = await http.get(uri).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('Request failed: ${response.statusCode}');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<List<CategoryModel>> getGenres() async {
    final data = await _get('/genre/movie/list');
    return (data['genres'] as List)
        .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<ItemModel>> getMoviesByGenre(int genreId) async {
    final data = await _get('/discover/movie', {'with_genres': '$genreId'});
    return (data['results'] as List)
        .map((e) => ItemModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<ItemModel> getMovieDetails(int movieId) async {
    return ItemModel.fromJson(await _get('/movie/$movieId'));
  }
}