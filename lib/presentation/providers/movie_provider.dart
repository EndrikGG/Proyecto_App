import 'package:flutter/material.dart';

import '../../domain/entities/movie.dart';
import '../../infrastructure/services/movie_service.dart';

class MovieProvider extends ChangeNotifier {
  final MovieService _service = MovieService();

  List<Movie> popularMovies = [];
  List<Movie> nowPlayingMovies = [];
  List<Movie> topRatedMovies = [];
  List<Movie> searchResults = [];

  bool isLoading = false;
  String? errorMessage;

  Future<void> loadMovies() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _service.getPopularMovies(),
        _service.getNowPlayingMovies(),
        _service.getTopRatedMovies(),
      ]);

      popularMovies = results[0];
      nowPlayingMovies = results[1];
      topRatedMovies = results[2];
    } catch (e) {
      errorMessage = 'No se pudieron cargar las películas.';
      debugPrint('Error: $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchMovies(String query) async {
    if (query.trim().isEmpty) {
      searchResults = [];
      notifyListeners();
      return;
    }

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      searchResults = await _service.searchMovies(query);
    } catch (e) {
      errorMessage = 'Error al buscar películas.';
      debugPrint('Error: $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
