// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:bfaf_restaurant_app/data/models/retaurants_model.dart';

class SearchRestaurant {
  bool error;
  int founded;
  List<RestaurantElement> restaurants;
  SearchRestaurant({
    required this.error,
    required this.founded,
    required this.restaurants,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error': error,
      'founded': founded,
      'restaurants': restaurants.map((x) => x.toMap()).toList(),
    };
  }

  factory SearchRestaurant.fromMap(Map<String, dynamic> map) {
    return SearchRestaurant(
      error: map['error'] as bool,
      founded: map['founded'] as int,
      restaurants: List<RestaurantElement>.from(
        (map['restaurants']).map<RestaurantElement>(
          (x) => RestaurantElement.fromMap(x as Map<String, dynamic>),
        ),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory SearchRestaurant.fromJson(String source) =>
      SearchRestaurant.fromMap(json.decode(source) as Map<String, dynamic>);
}
