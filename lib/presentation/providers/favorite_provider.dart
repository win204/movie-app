import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class FavoriteProvider extends ChangeNotifier {
  final box = Hive.box('favorites');

  List get favorites => box.values.toList();

  bool isFavorite(int id) {
    return box.containsKey(id);
  }

  void toggleFavorite(Map movie) {
    final id = movie["id"];

    if (box.containsKey(id)) {
      box.delete(id);
    } else {
      box.put(id, movie);
    }

    notifyListeners();
  }
}