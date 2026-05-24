import '../models/movie_model.dart';
import '../services/api_service.dart';

class MovieRepository {
  final ApiService apiService;

  MovieRepository(this.apiService);

  Future<List<Movie>> searchMovies(String query) {
    return apiService.searchMovies(query);
  }
}