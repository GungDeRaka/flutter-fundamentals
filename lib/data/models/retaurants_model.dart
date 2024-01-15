// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Restaurants {
    bool error;
    String message;
    int count;
    List<RestaurantElement> restaurants;

    Restaurants({
        required this.error,
        required this.message,
        required this.count,
        required this.restaurants,
    });


  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error': error,
      'message': message,
      'count': count,
      'restaurants': restaurants.map((x) => x.toMap()).toList(),
    };
  }

  factory Restaurants.fromMap(Map<String, dynamic> map) {
    return Restaurants(
      error: map['error'] as bool,
      message: map['message'] as String,
      count: map['count'] as int,
      restaurants: List<RestaurantElement>.from((map['restaurants']).map<RestaurantElement>((x) => RestaurantElement.fromMap(x as Map<String,dynamic>),),),
    );
  }

  String toJson() => json.encode(toMap());

  factory Restaurants.fromJson(String source) => Restaurants.fromMap(json.decode(source) as Map<String, dynamic>);
}

class RestaurantElement {
    String id;
    String name;
    String description;
    String pictureId;
    String city;
    double rating;

    RestaurantElement({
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

  factory RestaurantElement.fromMap(Map<String, dynamic> map) {
    return RestaurantElement(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      pictureId: map['pictureId'] as String,
      city: map['city'] as String,
      rating: map['rating'].toDouble() ,
    );
  }

  String toJson() => json.encode(toMap());

  factory RestaurantElement.fromJson(String source) => RestaurantElement.fromMap(json.decode(source) as Map<String, dynamic>);
}
