import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/movie.dart';
import '../providers/movie_provider.dart';
import '../widgets/movie_card.dart';
import 'movie_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  Timer? _debounce;

  String searchQuery = '';

  // Esperar antes de realizar la búsqueda
  void onSearchChanged(String query) {
    searchQuery = query.trim();

    _debounce?.cancel();

    if (searchQuery.isEmpty) {
      context.read<MovieProvider>().searchMovies('');
      setState(() {});
      return;
    }

    setState(() {});

    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (!mounted) return;

      context.read<MovieProvider>().searchMovies(searchQuery);
    });
  }

  // Limpiar el buscador
  void clearSearch() {
    _debounce?.cancel();
    _searchController.clear();

    setState(() {
      searchQuery = '';
    });

    context.read<MovieProvider>().searchMovies('');
  }

  // Abrir detalles
  void openMovieDetail(Movie movie) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MovieDetailScreen(movie: movie)),
    );
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Buscar películas',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Column(
        children: [
          // Campo de búsqueda
          Padding(
            padding: const EdgeInsets.all(16),

            child: TextField(
              controller: _searchController,
              onChanged: onSearchChanged,

              style: const TextStyle(color: Colors.white),

              decoration: InputDecoration(
                hintText: 'Escribe el nombre de una película...',
                prefixIcon: const Icon(Icons.search),

                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        onPressed: clearSearch,
                        icon: const Icon(Icons.close),
                      )
                    : null,

                filled: true,
                fillColor: const Color(0xFF1C242D),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Resultados
          Expanded(
            child: Consumer<MovieProvider>(
              builder: (context, provider, child) {
                // Mensaje inicial
                if (searchQuery.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.movie_filter_outlined,
                          size: 75,
                          color: Colors.grey,
                        ),

                        SizedBox(height: 15),

                        Text(
                          'Busca tus películas favoritas',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),

                        SizedBox(height: 5),

                        Text(
                          'Escribe un título para comenzar',
                          style: TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                }

                // Cargando
                if (provider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                // Error
                if (provider.errorMessage != null) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 55,
                          color: Colors.redAccent,
                        ),

                        const SizedBox(height: 12),

                        Text(
                          provider.errorMessage!,
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 12),

                        ElevatedButton(
                          onPressed: () {
                            provider.searchMovies(searchQuery);
                          },
                          child: const Text('Intentar nuevamente'),
                        ),
                      ],
                    ),
                  );
                }

                // Sin resultados
                if (provider.searchResults.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 65, color: Colors.grey),

                        SizedBox(height: 15),

                        Text(
                          'No se encontraron películas',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                }

                // Mostrar resultados
                return ListView.separated(
                  padding: const EdgeInsets.all(16),

                  itemCount: provider.searchResults.length,

                  separatorBuilder: (context, index) {
                    return const SizedBox(height: 20);
                  },

                  itemBuilder: (context, index) {
                    final movie = provider.searchResults[index];

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Póster
                        MovieCard(
                          movie: movie,
                          onTap: () {
                            openMovieDetail(movie);
                          },
                        ),

                        const SizedBox(width: 15),

                        // Información
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              openMovieDetail(movie);
                            },

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  movie.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 10),

                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                      size: 17,
                                    ),

                                    const SizedBox(width: 5),

                                    Text(
                                      movie.rating.toStringAsFixed(1),
                                      style: const TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 10),

                                Text(
                                  movie.releaseDate.isEmpty
                                      ? 'Fecha desconocida'
                                      : movie.releaseDate,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),

                                const SizedBox(height: 10),

                                Text(
                                  movie.overview.isEmpty
                                      ? 'Sin descripción disponible'
                                      : movie.overview,
                                  maxLines: 5,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.white70,
                                    height: 1.4,
                                  ),
                                ),

                                const SizedBox(height: 10),

                                const Text(
                                  'Ver detalles →',
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
