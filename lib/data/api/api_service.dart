// import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/restaurant_detail_model.dart';
import '../models/retaurants_model.dart';
import '../models/search_model.dart';

class ApiService {
  static const String _baseUrl = 'https://restaurant-api.dicoding.dev/';

  Future<Restaurants> fetchRestaurants() async {
    final response = await http.get(Uri.parse("${_baseUrl}list"));
    if (response.statusCode == 200) {
      return Restaurants.fromJson(response.body);
    } else {
      throw Exception('Failed to load Restaurants');
    }
  }

  Future<RestaurantDetail> fetchDetail(String id) async {
    final response = await http.get(Uri.parse("${_baseUrl}detail/$id"));
    if (response.statusCode == 200) {
      // print(response.body);
      return RestaurantDetail.fromJson(response.body);
    } else {
      throw Exception('Failed to load Restaurants');
    }
  }

  Future<SearchRestaurant> searchRestaurant(String query) async {
    final response = await http.get(Uri.parse('${_baseUrl}search?q=$query'));

    if (response.statusCode == 200) {
      return SearchRestaurant.fromJson(response.body);
    } else {
      throw Exception('Failed to load search results');
    }
  }
}
