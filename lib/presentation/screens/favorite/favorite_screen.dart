import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/favorite_provider.dart';
import '../detail/movie_detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fav = context.watch<FavoriteProvider>();

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: const Text("Favorites"),
        backgroundColor: Colors.black,
      ),

      body: fav.favorites.isEmpty
          ? const Center(
              child: Text(
                "No Favorite Movies",
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            )
          : ListView.builder(
              itemCount: fav.favorites.length,

              itemBuilder: (context, index) {
                final movie =
                    fav.favorites[index];

                return Card(
                  color: Colors.grey[900],

                  margin:
                      const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),

                  child: ListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              MovieDetailScreen(
                            title:
                                movie["title"],

                            image:
                                movie["image"],

                            rating:
                                movie["rating"],

                            overview:
                                "No overview available.",

                            releaseDate:
                                "Unknown",
                          ),
                        ),
                      );
                    },

                    leading: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(
                        8,
                      ),

                      child: Image.network(
                        movie["image"],
                        width: 50,
                        fit: BoxFit.cover,
                      ),
                    ),

                    title: Text(
                      movie["title"],

                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),

                    subtitle: Text(
                      "⭐ ${movie["rating"]}",

                      style: const TextStyle(
                        color: Colors.amber,
                      ),
                    ),

                    trailing: IconButton(
                      onPressed: () {
                        fav.toggleFavorite(
                          movie,
                        );
                      },

                      icon: const Icon(
                        Icons.favorite,
                        color: Colors.red,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}