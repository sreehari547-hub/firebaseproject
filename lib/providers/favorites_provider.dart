import 'package:flutter/foundation.dart';
import '../models/pet.dart';

class FavoritesProvider with ChangeNotifier {
  final List<Pet> _favoritePets = [];

  List<Pet> get favoritePets => _favoritePets;

  bool isFavorite(String petId) {
    return _favoritePets.any((pet) => pet.id == petId);
  }

  void addFavorite(Pet pet) {
    if (!isFavorite(pet.id)) {
      _favoritePets.add(pet);
      notifyListeners();
    }
  }

  void removeFavorite(String petId) {
    _favoritePets.removeWhere((pet) => pet.id == petId);
    notifyListeners();
  }

  void toggleFavorite(Pet pet) {
    if (isFavorite(pet.id)) {
      removeFavorite(pet.id);
    } else {
      addFavorite(pet);
    }
  }
}

