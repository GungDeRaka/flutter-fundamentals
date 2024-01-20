// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class CustomerReview {
    bool error;
    String message;
    List<CustomerReviewElement> customerReviews;

    CustomerReview({
        required this.error,
        required this.message,
        required this.customerReviews,
    });


  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error': error,
      'message': message,
      'customerReviews': customerReviews.map((x) => x.toMap()).toList(),
    };
  }

  factory CustomerReview.fromMap(Map<String, dynamic> map) {
    return CustomerReview(
      error: map['error'] as bool,
      message: map['message'] as String,
      customerReviews: List<CustomerReviewElement>.from((map['customerReviews'] ).map<CustomerReviewElement>((x) => CustomerReviewElement.fromMap(x as Map<String,dynamic>),),),
    );
  }

  String toJson() => json.encode(toMap());

  factory CustomerReview.fromJson(String source) => CustomerReview.fromMap(json.decode(source) as Map<String, dynamic>);
}

class CustomerReviewElement {
    String name;
    String review;
    String date;

    CustomerReviewElement({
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

  factory CustomerReviewElement.fromMap(Map<String, dynamic> map) {
    return CustomerReviewElement(
      name: map['name'] as String,
      review: map['review'] as String,
      date: map['date'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory CustomerReviewElement.fromJson(String source) => CustomerReviewElement.fromMap(json.decode(source) as Map<String, dynamic>);
}
