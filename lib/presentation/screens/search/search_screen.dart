import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/constants/api_constants.dart';
import '../../../data/models/movie_model.dart';
import '../../../data/services/api_service.dart';
import '../detail/movie_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() =>
      _SearchScreenState();
}

class _SearchScreenState
    extends State<SearchScreen> {
  final TextEditingController controller =
      TextEditingController();

  List<Movie> movies = [];

  bool loading = false;

  Timer? debounce;

  Future<void> searchMovies(String query) async {
    if (query.isEmpty) {
      setState(() {
        movies = [];
      });
      return;
    }

    setState(() {
      loading = true;
    });

    final result =
        await ApiService().searchMovies(query);

    setState(() {
      movies = result;
      loading = false;
    });
  }

  void onSearchChanged(String value) {
    if (debounce?.isActive ?? false) {
      debounce!.cancel();
    }

    debounce = Timer(
      const Duration(milliseconds: 500),
      () {
        searchMovies(value);
      },
    );
  }

  @override
  void dispose() {
    debounce?.cancel();
    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Search Movies"),
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: controller,
              onChanged: onSearchChanged,
              style:
                  const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Search movie...",
                hintStyle: const TextStyle(
                  color: Colors.white54,
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: Colors.red,
                ),
                filled: true,
                fillColor: Colors.grey[900],
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          if (loading)
            const Padding(
              padding: EdgeInsets.all(20),
              child: CircularProgressIndicator(
                color: Colors.red,
              ),
            ),

          if (!loading &&
              movies.isEmpty &&
              controller.text.isNotEmpty)
            const Expanded(
              child: Center(
                child: Text(
                  "No Movies Found",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                ),
              ),
            ),

          if (movies.isNotEmpty)
            Expanded(
              child: ListView.builder(
                itemCount: movies.length,
                itemBuilder: (context, index) {
                  final movie = movies[index];

                  final imageUrl =
                      "${ApiConstants.imageBaseUrl}${movie.image}";

                  return ListTile(
                    leading: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(8),
                      child: Image.network(
                        imageUrl,
                        width: 50,
                        fit: BoxFit.cover,
                        errorBuilder:
                            (
                              context,
                              error,
                              stackTrace,
                            ) {
                          return const Icon(
                            Icons.broken_image,
                          );
                        },
                      ),
                    ),

                    title: Text(
                      movie.title,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),

                    subtitle: Text(
                      "⭐ ${movie.rating}",
                      style: const TextStyle(
                        color: Colors.amber,
                      ),
                    ),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              MovieDetailScreen(
                            title: movie.title,
                            image: imageUrl,
                            rating: movie.rating,
                            overview: movie.overview,
                            releaseDate:
                                movie.releaseDate,
                          ),
                        ),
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