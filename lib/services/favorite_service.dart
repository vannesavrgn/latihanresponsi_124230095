import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/amiibo_model.dart';

class FavoriteService {
  static const String _favoritesKey = 'favorites';

  Future<List<Amiibo>> getFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? favoritesJson = prefs.getString(_favoritesKey);

      if (favoritesJson == null) {
        return [];
      }

      final List<dynamic> decoded = json.decode(favoritesJson);
      return decoded.map((json) => Amiibo.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<bool> addFavorite(Amiibo amiibo) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favorites = await getFavorites();

      // Check if already exists
      if (favorites.any(
        (fav) => fav.head == amiibo.head && fav.tail == amiibo.tail,
      )) {
        return false;
      }

      favorites.add(amiibo);
      final String encoded = json.encode(
        favorites.map((a) => a.toJson()).toList(),
      );
      await prefs.setString(_favoritesKey, encoded);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> removeFavorite(Amiibo amiibo) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favorites = await getFavorites();

      favorites.removeWhere(
        (fav) => fav.head == amiibo.head && fav.tail == amiibo.tail,
      );

      final String encoded = json.encode(
        favorites.map((a) => a.toJson()).toList(),
      );
      await prefs.setString(_favoritesKey, encoded);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isFavorite(Amiibo amiibo) async {
    final favorites = await getFavorites();
    return favorites.any(
      (fav) => fav.head == amiibo.head && fav.tail == amiibo.tail,
    );
  }
}
