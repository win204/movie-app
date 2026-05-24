import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/api_constants.dart';
import '../../../data/models/movie_model.dart';
import '../../../data/services/api_service.dart';
import '../../providers/favorite_provider.dart';
import '../detail/movie_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {
  List<Movie> movies = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchMovies();
  }

  Future<void> fetchMovies() async {
    movies =
        await ApiService().getPopularMovies();

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: const Text("🎬 MovieFlix"),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),

      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(
                color: Colors.red,
              ),
            )
          : RefreshIndicator(
              color: Colors.red,
              onRefresh: fetchMovies,

              child: GridView.builder(
                padding:
                    const EdgeInsets.all(12),

                itemCount: movies.length,

                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.58,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),

                itemBuilder:
                    (context, index) {
                  final movie =
                      movies[index];

                  final imageUrl =
                      "${ApiConstants.imageBaseUrl}${movie.image}";

                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius:
                          BorderRadius.circular(
                              18),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black54,
                          blurRadius: 10,
                        ),
                      ],
                    ),

                    child: Column(
                      children: [
                        Expanded(
                          child: Stack(
                            children: [
                              InkWell(
                                borderRadius:
                                    const BorderRadius.vertical(
                                  top:
                                      Radius.circular(
                                          18),
                                ),

                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (_) =>
                                              MovieDetailScreen(
                                        title:
                                            movie
                                                .title,
                                        image:
                                            imageUrl,
                                        rating:
                                            movie
                                                .rating,
                                        overview:
                                            movie
                                                .overview,
                                        releaseDate:
                                            movie
                                                .releaseDate,
                                      ),
                                    ),
                                  );
                                },

                                child: Hero(
                                  tag: imageUrl,

                                  child:
                                      ClipRRect(
                                    borderRadius:
                                        const BorderRadius.vertical(
                                      top:
                                          Radius.circular(
                                              18),
                                    ),

                                    child:
                                        Image.network(
                                      imageUrl,

                                      fit: BoxFit
                                          .cover,

                                      width: double
                                          .infinity,

                                      loadingBuilder:
                                          (
                                            context,
                                            child,
                                            loadingProgress,
                                          ) {
                                        if (loadingProgress ==
                                            null) {
                                          return child;
                                        }

                                        return const Center(
                                          child:
                                              CircularProgressIndicator(
                                            color:
                                                Colors.red,
                                          ),
                                        );
                                      },

                                      errorBuilder:
                                          (
                                            context,
                                            error,
                                            stackTrace,
                                          ) {
                                        return const Center(
                                          child:
                                              Icon(
                                            Icons
                                                .broken_image,
                                            color:
                                                Colors.white54,
                                            size:
                                                50,
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ),

                              Positioned(
                                top: 8,
                                right: 8,

                                child:
                                    Consumer<FavoriteProvider>(
                                  builder:
                                      (
                                        context,
                                        fav,
                                        child,
                                      ) {
                                    final liked =
                                        fav
                                            .isFavorite(
                                      movie.id,
                                    );

                                    return CircleAvatar(
                                      backgroundColor:
                                          Colors
                                              .black54,

                                      child:
                                          IconButton(
                                        onPressed:
                                            () {
                                          fav.toggleFavorite({
                                            "id":
                                                movie.id,
                                            "title":
                                                movie.title,
                                            "image":
                                                imageUrl,
                                            "rating":
                                                movie.rating,
                                          });
                                        },

                                        icon:
                                            Icon(
                                          liked
                                              ? Icons.favorite
                                              : Icons.favorite_border,

                                          color:
                                              Colors.red,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding:
                              const EdgeInsets
                                  .all(8),

                          child: Column(
                            children: [
                              Text(
                                movie.title,

                                maxLines: 1,

                                overflow:
                                    TextOverflow
                                        .ellipsis,

                                style:
                                    const TextStyle(
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),

                              const SizedBox(
                                  height: 4),

                              Text(
                                "⭐ ${movie.rating}",

                                style:
                                    const TextStyle(
                                  color:
                                      Colors.amber,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
    );
  }
}