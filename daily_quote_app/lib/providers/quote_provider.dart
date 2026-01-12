import 'package:flutter/foundation.dart';
import '../models/quote.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

class QuoteProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();

  Quote? _currentQuote;
  List<Quote> _favorites = [];
  bool _isLoading = false;
  String? _error;

  Quote? get currentQuote => _currentQuote;
  List<Quote> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get error => _error;

  QuoteProvider() {
    _loadFavorites();
    fetchNewQuote();
  }

  Future<void> _loadFavorites() async {
    _favorites = await _storageService.getFavorites();
    notifyListeners();
  }

  Future<void> fetchNewQuote() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _currentQuote = await _apiService.fetchRandomQuote();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(Quote quote) async {
    final isFav = isFavorite(quote.id);
    if (isFav) {
      await _storageService.removeFavorite(quote.id);
      _favorites.removeWhere((q) => q.id == quote.id);
    } else {
      await _storageService.saveFavorite(quote);
      _favorites.add(quote);
    }
    notifyListeners();
  }
  
  // Also expose a method to remove specifically (for list view)
  Future<void> removeFavorite(Quote quote) async {
    await _storageService.removeFavorite(quote.id);
    _favorites.removeWhere((q) => q.id == quote.id);
    notifyListeners();
  }

  bool isFavorite(int id) {
    return _favorites.any((q) => q.id == id);
  }
}
