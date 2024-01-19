// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class RestaurantDetail {
  bool error;
  String message;
  RestaurantAttribute restaurant;

  RestaurantDetail({
    required this.error,
    required this.message,
    required this.restaurant,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error': error,
      'message': message,
      'restaurant': restaurant.toMap(),
    };
  }

  factory RestaurantDetail.fromMap(Map<String, dynamic> map) {
    return RestaurantDetail(
      error: map['error'] as bool,
      message: map['message'] as String,
      restaurant: RestaurantAttribute.fromMap(
          map['restaurant'] as Map<String, dynamic>),
    );
  }

  String toJson() => json.encode(toMap());

  factory RestaurantDetail.fromJson(String source) =>
      RestaurantDetail.fromMap(json.decode(source) as Map<String, dynamic>);
}

class RestaurantAttribute {
  String id;
  String name;
  String city;
  String description;
  String pictureId;
  String address;
  double rating;

  List<Category> categories;
  Menus menus;
  List<CustomerReview> customerReviews;

  RestaurantAttribute({
    required this.id,
    required this.name,
    required this.description,
    required this.city,
    required this.address,
    required this.pictureId,
    required this.categories,
    required this.menus,
    required this.rating,
    required this.customerReviews,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'city': city,
      'address': address,
      'pictureId': pictureId,
      'categories': categories.map((x) => x.toMap()).toList(),
      'menus': menus.toMap(),
      'rating': rating,
      'customerReviews': customerReviews.map((x) => x.toMap()).toList(),
    };
  }

  factory RestaurantAttribute.fromMap(Map<String, dynamic> map) {
    return RestaurantAttribute(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      city: map['city'] as String,
      address: map['address'] as String,
      pictureId: map['pictureId'] as String,
      categories: List<Category>.from(
        (map['categories']).map<Category>(
          (x) => Category.fromMap(x as Map<String, dynamic>),
        ),
      ),
      menus: Menus.fromMap(map['menus'] as Map<String, dynamic>),
      rating: map['rating'].toDouble(),
      customerReviews: List<CustomerReview>.from(
        (map['customerReviews']).map<CustomerReview>(
          (x) => CustomerReview.fromMap(x as Map<String, dynamic>),
        ),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory RestaurantAttribute.fromJson(String source) =>
      RestaurantAttribute.fromMap(json.decode(source) as Map<String, dynamic>);
}

class Category {
  String name;

  Category({
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
    };
  }

  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      name: map['name'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Category.fromJson(String source) =>
      Category.fromMap(json.decode(source) as Map<String, dynamic>);
}

class CustomerReview {
  String name;
  String review;
  String date;

  CustomerReview({
    required this.name,
    required this.review,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'review': review,
      'date': date,
    };
  }

  factory CustomerReview.fromMap(Map<String, dynamic> map) {
    return CustomerReview(
      name: map['name'] as String,
      review: map['review'] as String,
      date: map['date'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory CustomerReview.fromJson(String source) =>
      CustomerReview.fromMap(json.decode(source) as Map<String, dynamic>);
}

class Menus {
  List<Category> foods;
  List<Category> drinks;

  Menus({
    required this.foods,
    required this.drinks,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'foods': foods.map((x) => x.toMap()).toList(),
      'drinks': drinks.map((x) => x.toMap()).toList(),
    };
  }

  factory Menus.fromMap(Map<String, dynamic> map) {
    return Menus(
      foods: List<Category>.from(
        (map['foods']).map<Category>(
          (x) => Category.fromMap(x as Map<String, dynamic>),
        ),
      ),
      drinks: List<Category>.from(
        (map['drinks']).map<Category>(
          (x) => Category.fromMap(x as Map<String, dynamic>),
        ),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory Menus.fromJson(String source) =>
      Menus.fromMap(json.decode(source) as Map<String, dynamic>);
}
