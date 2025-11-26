import 'package:flutter/material.dart';
import 'package:latihan_responsi/models/amiibo_model.dart';
import 'package:latihan_responsi/services/amiibo_api_service.dart';
import 'package:latihan_responsi/services/favorite_service.dart';

class AmiiboProvider with ChangeNotifier {
  final AmiiboApiService _apiService = AmiiboApiService();
  final FavoriteService _favoriteService = FavoriteService();

  List<Amiibo> _amiiboList = [];
  List<Amiibo> _favorites = [];
  bool _isLoading = false;
  String? _error;

  List<Amiibo> get amiiboList => _amiiboList;
  List<Amiibo> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadAmiibo() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _amiiboList = await _apiService.getAllAmiibo();
      _error = null;
    } catch (e) {
      _error = e.toString();
      _amiiboList = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadFavorites() async {
    _favorites = await _favoriteService.getFavorites();
    notifyListeners();
  }

  Future<bool> toggleFavorite(Amiibo amiibo) async {
    final isFav = await _favoriteService.isFavorite(amiibo);

    if (isFav) {
      await _favoriteService.removeFavorite(amiibo);
    } else {
      await _favoriteService.addFavorite(amiibo);
    }

    await loadFavorites();
    return !isFav;
  }

  Future<bool> isFavorite(Amiibo amiibo) async {
    return await _favoriteService.isFavorite(amiibo);
  }

  Future<void> removeFavorite(Amiibo amiibo) async {
    await _favoriteService.removeFavorite(amiibo);
    await loadFavorites();
  }
}
