import 'package:bfaf_restaurant_app/data/models/retaurants_model.dart';
import 'package:flutter/material.dart';

import '../data/db/database_helper.dart';
import '../utils/result_state.dart';

class DatabaseProvider extends ChangeNotifier {
  final DatabaseHelper databaseHelper;

  DatabaseProvider({required this.databaseHelper}) {
    _getFavourites();
  }

  late ResultState _state;
  ResultState get state => _state;

  String _message = '';
  String get message => _message;

  List<RestaurantElement> _favourites = [];
  List<RestaurantElement> get favourites => _favourites;

  void _getFavourites() async {
    _favourites = await databaseHelper.getFavourites();
    if (_favourites.isNotEmpty) {
      _state = ResultState.hasData;
    } else {
      _state = ResultState.noData;
      _message = 'Empty Data';
    }
    notifyListeners();
  }

  void addFavourite(RestaurantElement restaurantElement) async {
    try {
      await databaseHelper.insertFavourite(restaurantElement);
      _getFavourites();
    } catch (e) {
      _state = ResultState.error;
      _message = 'Error: $e';
      notifyListeners();
    }
  }

  Future<bool> isFavourited(String id) async {
    final favouritedRestaurant = await databaseHelper.getFavouriteById(id);
    return favouritedRestaurant.isNotEmpty;
  }

  void removeFavourite(String id) async {
    try {
      await databaseHelper.removeFavourite(id);
      _getFavourites();
    } catch (e) {
      _state = ResultState.error;
      _message = 'Error: $e';
      notifyListeners();
    }
  }
}
