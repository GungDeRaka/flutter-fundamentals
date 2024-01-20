// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import '../data/api/api_service.dart';
import '../data/models/search_model.dart';
import 'restaurant_providers.dart';

class SearchProvider extends ChangeNotifier {
  SearchProvider({
    required this.apiService,
    required this.query,
  }) {
    performSearch(query);
  }

  final ApiService apiService;
  String query;

  String _message = '';
  SearchRestaurant _searchResults =
      SearchRestaurant(error: true, founded: 0, restaurants: []);

  late ResultState _state;

  String get message => _message;

  SearchRestaurant get searchResults => _searchResults;

  ResultState get state => _state;

  Future<dynamic> performSearch(String query) async {
    try {
      _state = ResultState.loading;
      notifyListeners();
      final results = await ApiService().searchRestaurant(query);
      if (results.restaurants.isEmpty || searchResults.restaurants == []) {
        _state = ResultState.noData;
        notifyListeners();
        return _message =
            "Yah..., kami tidak menemukan Restaurant yang Anda cari";
      } else {
        _state = ResultState.hasData;
        notifyListeners();
        return _searchResults = results;
      }
    } catch (e) {
      _state = ResultState.error;
      notifyListeners();
      throw _message = "Error --> $e";
    }
  }
}
