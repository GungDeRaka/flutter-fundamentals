import 'package:bfaf_restaurant_app/data/models/restaurant_detail_model.dart';
import 'package:flutter/material.dart';

import '../data/api/api_service.dart';
import 'restaurant_providers.dart';



class DetailProvider extends ChangeNotifier {
  DetailProvider({
    required this.id,
    required this.apiService,
  }) {
    fetchDetail();
  }

  final ApiService apiService;
  final String id;
  bool isDetailFetched= false;
  String name = '';
  String review = '';

  late RestaurantDetail _detailResult;
  String _message = '';
  late ResultState _state;

  String get message => _message;

  // String get name => _name;
  // set name(String value) {
  //   assert(value.isNotEmpty);
  //   _name = value;
  // }

  // String get review => _review;
  // set review(String value) {
  //   assert(value.isNotEmpty);
  //   _review = value;
  // }

  RestaurantDetail get detailResult => _detailResult;

  ResultState get state => _state;

  Future fetchDetail() async {
    try {
      _state = ResultState.loading;
      notifyListeners();
      final detail = await apiService.fetchDetail(id);
      if (detail.error) {
        _state = ResultState.noData;
        notifyListeners();
        return _message = "Empty data!";
      } else {
        _state = ResultState.hasData;
        isDetailFetched=true;
        notifyListeners();
        return _detailResult = detail;
      }
    } catch (e) {
      _state = ResultState.error;
      notifyListeners();
      throw _message = "Error --> $e";
    }
  }

  Future fetchReview() async {
    try {
      isDetailFetched= false;
      notifyListeners();
      final reviews = await apiService.postReview(id, name, review);
      if (reviews.customerReviews.isEmpty) {
        return _message = "Empty data!";
      } else {
        isDetailFetched= true;
        notifyListeners();
        return _detailResult.restaurant.customerReviews = reviews.customerReviews;
      }
    } catch (e) {
      _state = ResultState.error;
      notifyListeners();
      throw _message = "Error --> $e";
    }
  }
}
