class Movie {
  final int id;
  final String title;
  final String image;
  final double rating;
  final String overview;
  final String releaseDate;

  Movie({
    required this.id,
    required this.title,
    required this.image,
    required this.rating,
    required this.overview,
    required this.releaseDate,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json["id"],
      title: json["title"] ?? "",
      image: json["poster_path"] ?? "",
      rating: (json["vote_average"] ?? 0).toDouble(),
      overview: json["overview"] ?? "",
      releaseDate: json["release_date"] ?? "",
    );
  }
}