
import 'package:bfaf_restaurant_app/data/models/retaurants_model.dart';
import 'package:flutter/material.dart';

import '../data/api/api_service.dart';

enum ResultState { loading, noData, hasData, error }

class RestaurantProvider extends ChangeNotifier {
  RestaurantProvider({
    required this.apiService,
  }) {
    _fetchAllRestaurants();
  }

  final ApiService apiService;
  String? id;

  late Restaurants _restaurantsResult;

  String _message = '';
  late ResultState _state;

  String get message => _message;

  Restaurants get result => _restaurantsResult;

  ResultState get state => _state;

  Future _fetchAllRestaurants() async {
    try {
      _state = ResultState.loading;
      notifyListeners();
      final restaurants = await apiService.fetchRestaurants();
      if (restaurants.restaurants.isEmpty) {
        _state = ResultState.noData;
        notifyListeners();
        return _message = "Empty data!";
      } else {
        _state = ResultState.hasData;
        notifyListeners();
        return _restaurantsResult = restaurants;
      }
    } catch (e) {
      _state = ResultState.error;
      notifyListeners();
      throw _message = "Error --> $e";
    }
  }
}

// class RestoDetailProvider extends ChangeNotifier {
//   RestoDetailProvider({
//     required this.id,
//     required this.apiService,
//   }) {
//     _fetchDetailRestaurant(id);
//   }

//   final ApiService apiService;
//   final String id;

//   late RestaurantDetail _restoDetail;

//   String _message = '';
//   late ResultState _state;

//   String get message => _message;

//   RestaurantDetail get result => _restoDetail;

//   ResultState get state => _state;
//   Future _fetchDetailRestaurant(String id) async {
//     try {
//       _state = ResultState.loading;
//       notifyListeners();
//       final restaurant = await apiService.fetchDetail(id);
//         _state = ResultState.hasData;
//         notifyListeners();
//         return _restoDetail = restaurant;
      
//     } catch (e) {
//       _state = ResultState.error;
//       notifyListeners();
//       throw _message = "Error --> $e";
//     }
//   }
// }
