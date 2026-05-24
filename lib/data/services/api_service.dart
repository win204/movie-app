import 'package:dio/dio.dart';

import '../../core/constants/api_constants.dart';
import '../models/movie_model.dart';

class ApiService {
  final Dio dio = Dio(
    BaseOptions(
      connectTimeout:
          const Duration(seconds: 30),

      receiveTimeout:
          const Duration(seconds: 30),
    ),
  );

  Future<List<Movie>> getPopularMovies() async {
    try {
      final response = await dio.get(
        "${ApiConstants.baseUrl}/movie/popular",

        queryParameters: {
          "api_key":
              ApiConstants.apiKey,
        },
      );

      return (response.data["results"]
              as List)
          .map(
            (e) => Movie.fromJson(e),
          )
          .toList();
    } catch (e) {
      print(
        "Popular Movies Error: $e",
      );

      return [];
    }
  }

  Future<List<Movie>> searchMovies(
    String query,
  ) async {
    try {
      final response = await dio.get(
        "${ApiConstants.baseUrl}/search/movie",

        queryParameters: {
          "api_key":
              ApiConstants.apiKey,

          "query": query,
        },
      );

      return (response.data["results"]
              as List)
          .map(
            (e) => Movie.fromJson(e),
          )
          .toList();
    } catch (e) {
      print(
        "Search Movies Error: $e",
      );

      return [];
    }
  }
}