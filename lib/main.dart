import 'package:bfaf_restaurant_app/data/api/api_service.dart';
import 'package:bfaf_restaurant_app/pages/restaurant_list_page.dart';
import 'package:bfaf_restaurant_app/providers/restaurant_providers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(),
      home: ChangeNotifierProvider(
        create: (_) {
          return RestaurantProvider(apiService: ApiService());
        },
        child: const RestaurantListPage(),
      ),
    );
  }
}
