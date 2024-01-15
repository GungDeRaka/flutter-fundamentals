// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class SearchRestaurant {
    bool error;
    int founded;
    List<Restaurant> restaurants;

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
      restaurants: List<Restaurant>.from((map['restaurants'] as List<int>).map<Restaurant>((x) => Restaurant.fromMap(x as Map<String,dynamic>),),),
    );
  }

  String toJson() => json.encode(toMap());

  factory SearchRestaurant.fromJson(String source) => SearchRestaurant.fromMap(json.decode(source) as Map<String, dynamic>);
}

class Restaurant {
    String id;
    String name;
    String description;
    String pictureId;
    String city;
    double rating;

    Restaurant({
        required this.id,
        required this.name,
        required this.description,
        required this.pictureId,
        required this.city,
        required this.rating,
    });


  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'pictureId': pictureId,
      'city': city,
      'rating': rating,
    };
  }

  factory Restaurant.fromMap(Map<String, dynamic> map) {
    return Restaurant(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      pictureId: map['pictureId'] as String,
      city: map['city'] as String,
      rating: map['rating'] as double,
    );
  }

  String toJson() => json.encode(toMap());

  factory Restaurant.fromJson(String source) => Restaurant.fromMap(json.decode(source) as Map<String, dynamic>);
}
