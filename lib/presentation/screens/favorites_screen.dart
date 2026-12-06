import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favorites_provider.dart';
import '../widgets/movie_card.dart';
import 'movie_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mis favoritos',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Consumer<FavoritesProvider>(
        builder: (context, provider, child) {
          // Cargando favoritos
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // Lista vacía
          if (provider.favorites.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.favorite_border,
                    size: 75,
                    color: Colors.grey,
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'Todavía no tienes favoritos',
                    style: TextStyle(fontSize: 17, color: Colors.grey),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Agrega películas desde sus detalles',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                ],
              ),
            );
          }

          // Mostrar películas favoritas
          return GridView.builder(
            padding: const EdgeInsets.all(16),

            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.57,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
            ),

            itemCount: provider.favorites.length,

            itemBuilder: (context, index) {
              final movie = provider.favorites[index];

              return Stack(
                children: [
                  MovieCard(
                    movie: movie,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return MovieDetailScreen(movie: movie);
                          },
                        ),
                      );
                    },
                  ),

                  // Botón para quitar de favoritos
                  Positioned(
                    top: 5,
                    right: 5,
                    child: Material(
                      color: Colors.black.withValues(alpha: 0.7),
                      shape: const CircleBorder(),
                      child: IconButton(
                        onPressed: () {
                          provider.toggleFavorite(movie);
                        },
                        icon: const Icon(
                          Icons.favorite,
                          color: Colors.redAccent,
                          size: 20,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 36,
                          minHeight: 36,
                        ),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
