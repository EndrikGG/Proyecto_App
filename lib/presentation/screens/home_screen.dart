import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/movie.dart';
import '../providers/movie_provider.dart';
import '../widgets/movie_carousel.dart';
import '../widgets/movie_section.dart';
import 'movie_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MovieProvider>().loadMovies();
    });
  }

  // Abrir detalles de una película
  void openMovieDetail(Movie movie) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MovieDetailScreen(movie: movie)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CineApp',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search))],
      ),

      body: Consumer<MovieProvider>(
        builder: (context, provider, child) {
          // Cargando películas
          if (provider.isLoading && provider.popularMovies.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          // Mostrar error
          if (provider.errorMessage != null && provider.popularMovies.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 60,
                      color: Colors.redAccent,
                    ),

                    const SizedBox(height: 15),

                    Text(provider.errorMessage!, textAlign: TextAlign.center),

                    const SizedBox(height: 15),

                    ElevatedButton(
                      onPressed: () {
                        provider.loadMovies();
                      },
                      child: const Text('Intentar nuevamente'),
                    ),
                  ],
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: provider.loadMovies,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                const SizedBox(height: 10),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Películas Populares',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 15),

                MovieCarousel(
                  movies: provider.popularMovies,
                  onMovieTap: openMovieDetail,
                ),

                const SizedBox(height: 30),

                MovieSection(
                  title: 'En cartelera',
                  movies: provider.nowPlayingMovies,
                  onMovieTap: openMovieDetail,
                ),

                const SizedBox(height: 25),

                MovieSection(
                  title: 'Mejor valoradas',
                  movies: provider.topRatedMovies,
                  onMovieTap: openMovieDetail,
                ),

                const SizedBox(height: 25),
              ],
            ),
          );
        },
      ),
    );
  }
}
