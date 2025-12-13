import 'package:flutter/material.dart';
import '../models/Meal.dart';

class FavouriteService extends ChangeNotifier {

  final List<Meal> _favourites = [];

  List<Meal> get favourites => List.unmodifiable(_favourites);

  bool addToFavourites(Meal meal){
    if (isFavourite(meal.id)){
      return false;
    }
    _favourites.add(meal);
    notifyListeners();
    return true;
  }
  
  bool removeFromFavourites(Meal meal){
    bool removeF = removeById(meal.id);
    notifyListeners();
    return removeF;
  }

  bool toggleFavourite(Meal meal) {
    if (isFavourite(meal.id)) {
      removeFromFavourites(meal);
      return false;
    } else {
      addToFavourites(meal);
      return true;
    }
  }

  bool isFavourite(String id) {
    return _favourites.any((m) => m.id == id);
  }

  bool removeById(String id) {
    final index = _favourites.indexWhere((m) => m.id == id);
    if (index == -1) return false;
    _favourites.removeAt(index);
    return true;
  }

  void clear(){
    _favourites.clear();
  }
}