import 'package:bfaf_restaurant_app/pages/restaurant_list_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
      ),
      initialRoute: '/listPage',
      routes: {
        '/listPage': (context) => const RestaurantList(),
      },
    );
  }
}

