// ignore_for_file: public_member_api_docs, sort_constructors_first
import "dart:convert";



class Restaurant {
  String id;
  String name;
  String description;
  String pictureId;
  String city;
  double rating;
  Menus menus;

  Restaurant({
    required this.id,
    required this.name,
    required this.description,
    required this.pictureId,
    required this.city,
    required this.rating,
    required this.menus,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      "id": id,
      "name": name,
      "description": description,
      "pictureId": pictureId,
      "city": city,
      "rating": rating,
      "menus": menus.toMap(),
    };
  }

  factory Restaurant.fromMap(Map<String, dynamic> map) {
    return Restaurant(
      id: map["id"] as String,
      name: map["name"] as String,
      description: map["description"] as String,
      pictureId: map["pictureId"] as String,
      city: map["city"] as String,
      rating: map["rating"].toDouble() as double,
      menus: Menus.fromMap(map["menus"] as Map<String, dynamic>),
    );
  }

  String toJson() => json.encode(toMap());

  factory Restaurant.fromJson(String source) =>
      Restaurant.fromMap(json.decode(source) as Map<String, dynamic>);

 
}

class Menus {
  List<Drink> foods;
  List<Drink> drinks;

  Menus({
    required this.foods,
    required this.drinks,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      "foods": foods.map((x) => x.toMap()).toList(),
      "drinks": drinks.map((x) => x.toMap()).toList(),
    };
  }

  factory Menus.fromMap(Map<String, dynamic> map) {
    return Menus(
      foods: List<Drink>.from(
        (map["foods"]).map<Drink>(
          (x) => Drink.fromMap(x as Map<String, dynamic>),
        ),
      ),
      drinks: List<Drink>.from(
        (map["drinks"]).map<Drink>(
          (x) => Drink.fromMap(x as Map<String, dynamic>),
        ),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory Menus.fromJson(String source) =>
      Menus.fromMap(json.decode(source) as Map<String, dynamic>);
}

class Drink {
  String name;

  Drink({
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      "name": name,
    };
  }

  factory Drink.fromMap(Map<String, dynamic> map) {
    return Drink(
      name: map["name"] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Drink.fromJson(String source) =>
      Drink.fromMap(json.decode(source) as Map<String, dynamic>);
}

List<Restaurant> parseRestaurants(String? json) {
  if (json == null) {
    return [];
  }
  final parsed = jsonDecode(json);
  List<Restaurant> restaurants = List<Restaurant>.from(parsed["restaurants"]
      .map((restaurant) => Restaurant.fromMap(restaurant)));
  return restaurants;
}
