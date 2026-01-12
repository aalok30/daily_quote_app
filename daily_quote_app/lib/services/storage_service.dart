import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quote.dart';

class StorageService {
  static const String _favoritesKey = 'favorite_quotes';

  Future<void> saveFavorite(Quote quote) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> favorites = prefs.getStringList(_favoritesKey) ?? [];
    
    // Check if already exists to avoid duplicates
    final bool exists = favorites.any((item) {
      final Map<String, dynamic> jsonMap = json.decode(item);
      return jsonMap['id'] == quote.id;
    });

    if (!exists) {
      favorites.add(json.encode(quote.toJson()));
      await prefs.setStringList(_favoritesKey, favorites);
    }
  }

  Future<void> removeFavorite(int id) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favorites = prefs.getStringList(_favoritesKey) ?? [];
    
    favorites.removeWhere((item) {
      final Map<String, dynamic> jsonMap = json.decode(item);
      return jsonMap['id'] == id;
    });

    await prefs.setStringList(_favoritesKey, favorites);
  }

  Future<List<Quote>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> favorites = prefs.getStringList(_favoritesKey) ?? [];
    
    return favorites.map((item) {
      return Quote.fromJson(json.decode(item));
    }).toList();
  }
  
  Future<bool> isFavorite(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> favorites = prefs.getStringList(_favoritesKey) ?? [];
     return favorites.any((item) {
      final Map<String, dynamic> jsonMap = json.decode(item);
      return jsonMap['id'] == id;
    });
  }
}
