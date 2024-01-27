import 'dart:io';

import 'package:bfaf_restaurant_app/data/models/retaurants_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;
import '../providers/provider_export.dart';
import '../data/api/api_service.dart';


class RestaurantProvider extends ChangeNotifier {
  RestaurantProvider({
    required this.apiService,
  }) {
    _fetchAllRestaurants();
  }

  final ApiService apiService;

  String _message = '';
  late Restaurants _restaurantsResult;
  late ResultState _state;

  String get message => _message;

  Restaurants get result => _restaurantsResult;

  ResultState get state => _state;

  Future _fetchAllRestaurants() async {
    try {
      _state = ResultState.loading;
      notifyListeners();
      final restaurants = await apiService.fetchRestaurants(http.Client());
      if (restaurants.restaurants.isEmpty) {
        _state = ResultState.noData;
        notifyListeners();
        return _message = "Empty data!";
      } else {
        _state = ResultState.hasData;
        notifyListeners();
        return _restaurantsResult = restaurants;
      }
    } on SocketException {
      _state = ResultState.error;
      notifyListeners();
      return _message = 'No Internet Connection';
    } 
  }
}
