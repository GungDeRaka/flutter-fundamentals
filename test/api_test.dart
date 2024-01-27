

import 'package:bfaf_restaurant_app/data/api/api_service.dart';
import 'package:bfaf_restaurant_app/data/models/retaurants_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'api_test.mocks.dart';

@GenerateMocks([http.Client])
void main(){
group('fetchRestaurants', () {
  var apiUrl= 'https://restaurant-api.dicoding.dev/list';
    test('returns a Restaurant if the http call completes successfully', () async {
      final client = MockClient();
      when(client
              .get(Uri.parse(apiUrl)))
          .thenAnswer((_) async =>
              http.Response('{"error": false,"message": "success","count": 20,"restaurants": []}',200));

      expect(await ApiService().fetchRestaurants(client), isA<Restaurants>());
    });

    test('throws an exception if the http call completes with an error', (){
      final client = MockClient();

      // Use Mockito to return an unsuccessful response when it calls the
      // provided http.Client.
      when(client
              .get(Uri.parse(apiUrl)))
          .thenAnswer((_) async => http.Response('Not Found', 404));

      expect(ApiService().fetchRestaurants(client), throwsException);
    });
  });
}
