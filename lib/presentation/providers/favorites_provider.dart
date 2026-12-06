import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/movie.dart';
import '../../infrastructure/models/movie_model.dart';

class FavoritesProvider extends ChangeNotifier {
  static const String _storageKey = 'favorite_movies';

  List<Movie> favorites = [];

  bool isLoading = true;

  // Cargar favoritos guardados
  Future<void> loadFavorites() async {
    isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();

      final savedMovies = prefs.getStringList(_storageKey) ?? [];

      favorites = savedMovies.map((movieJson) {
        final Map<String, dynamic> data = jsonDecode(movieJson);
        return MovieModel.fromJson(data);
      }).toList();
    } catch (e) {
      debugPrint('Error al cargar favoritos: $e');
      favorites = [];
    }

    isLoading = false;
    notifyListeners();
  }

  // Comprobar si una película es favorita
  bool isFavorite(int movieId) {
    return favorites.any((movie) => movie.id == movieId);
  }

  // Agregar o quitar una película
  Future<void> toggleFavorite(Movie movie) async {
    if (isFavorite(movie.id)) {
      favorites.removeWhere((item) => item.id == movie.id);
    } else {
      favorites.add(movie);
    }

    notifyListeners();

    await _saveFavorites();
  }

  // Guardar favoritos en el dispositivo
  Future<void> _saveFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final savedMovies = favorites.map((movie) {
        return jsonEncode({
          'id': movie.id,
          'title': movie.title,
          'overview': movie.overview,
          'poster_path': movie.posterPath,
          'backdrop_path': movie.backdropPath,
          'vote_average': movie.rating,
          'release_date': movie.releaseDate,
        });
      }).toList();

      await prefs.setStringList(_storageKey, savedMovies);
    } catch (e) {
      debugPrint('Error al guardar favoritos: $e');
    }
  }
}
