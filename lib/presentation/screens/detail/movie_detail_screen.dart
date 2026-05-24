import 'package:flutter/material.dart';

class MovieDetailScreen extends StatelessWidget {
  final String title;
  final String image;
  final double rating;
  final String overview;
  final String releaseDate;

  const MovieDetailScreen({
    super.key,
    required this.title,
    required this.image,
    required this.rating,
    required this.overview,
    required this.releaseDate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              image,
              width: double.infinity,
              height: 450,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 16),

            Text(
              title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "⭐ $rating",
              style: const TextStyle(
                color: Colors.amber,
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "Release: $releaseDate",
              style: const TextStyle(
                color: Colors.white70,
              ),
            ),

            const Padding(
              padding: EdgeInsets.all(18),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Overview",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
              ),
              child: Text(
                overview,
                style: const TextStyle(
                  color: Colors.white70,
                  height: 1.6,
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}