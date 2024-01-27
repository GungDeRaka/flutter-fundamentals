// import 'dart:convert';



import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/customer_review_model.dart';
import '../models/restaurant_detail_model.dart';
import '../models/retaurants_model.dart';
import '../models/search_model.dart';

class ApiService {
  static const String _baseUrl = 'https://restaurant-api.dicoding.dev/';

  Future<Restaurants> fetchRestaurants(http.Client client) async {
    final response = await client.get(Uri.parse("${_baseUrl}list"));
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

  Future<CustomerReview> postReview(String id, String name, String review) async {
// Ganti URL_API dengan URL yang sesuai

    final response = await http.post(
      Uri.parse("$_baseUrl/review"),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(
        {
          "id": id,
          "name": name,
          "review":review
        }
      ),
    );

    if (response.statusCode == 201) {
      // Jika respons berhasil (status code 200), Anda dapat mengakses data dari respons.
      return CustomerReview.fromJson(response.body);
    } else {
      // Jika respons tidak berhasil, Anda dapat menangani kesalahan di sini.
      throw ("Error: ${response.statusCode}");
    }
  }
}
