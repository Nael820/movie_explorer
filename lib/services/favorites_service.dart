import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/movie.dart';

class FavoritesService {
  static const String _key = 'favorites';

  Future<List<Movie>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_key) ?? [];
    return jsonList
        .map((s) => Movie.fromJson(jsonDecode(s)))
        .toList();
  }

  Future<void> saveFavorites(List<Movie> favorites) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = favorites.map((m) => jsonEncode(m.toJson())).toList();
    await prefs.setStringList(_key, jsonList);
  }
}
