import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../config/constants/api_constants.dart';
import '../../domain/entities/movie.dart';
import '../models/movie_model.dart';

class MovieService {
  Future<List<Movie>> getMovies(String endpoint) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');

    final response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer ${ApiConstants.accessToken}',
        'accept': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List results = data['results'];

      return results.map((movie) => MovieModel.fromJson(movie)).toList();
    } else {
      throw Exception('Error al obtener películas: ${response.statusCode}');
    }
  }

  // Películas populares
  Future<List<Movie>> getPopularMovies() {
    return getMovies('/movie/popular?language=es-MX');
  }

  // Películas en cartelera
  Future<List<Movie>> getNowPlayingMovies() {
    return getMovies('/movie/now_playing?language=es-MX');
  }

  // Películas mejor valoradas
  Future<List<Movie>> getTopRatedMovies() {
    return getMovies('/movie/top_rated?language=es-MX');
  }

  // Buscar películas
  Future<List<Movie>> searchMovies(String query) {
    final encodedQuery = Uri.encodeQueryComponent(query);

    return getMovies('/search/movie?query=$encodedQuery&language=es-MX');
  }
}
