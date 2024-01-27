import 'package:bfaf_restaurant_app/data/api/api_service.dart';
import 'package:bfaf_restaurant_app/pages/home_page.dart';
import 'package:bfaf_restaurant_app/pages/restaurant_detail_page.dart';
import 'package:bfaf_restaurant_app/pages/restaurant_list_page.dart';
import 'package:bfaf_restaurant_app/pages/search_restaurant_page.dart';
import 'package:bfaf_restaurant_app/providers/provider_export.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'common/style.dart';
import 'data/db/database_helper.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers: [
          ChangeNotifierProvider<RestaurantProvider>(
            create: (_) => RestaurantProvider(apiService: ApiService()),
          ),
          ChangeNotifierProvider<DatabaseProvider>(
            create: (_) => DatabaseProvider(databaseHelper: DatabaseHelper()),
          ),
          
        ],
        child: MaterialApp(
          title: 'Flutter Demo',
          theme: ThemeData(
            // scaffoldBackgroundColor: secondaryColor,
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: primaryColor,
                  secondary: secondaryColor,
                  onPrimary: Colors.black,
                ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: secondaryColor,
                foregroundColor: primaryColor,
                textStyle: const TextStyle(),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(0),
                  ),
                ),
              ),
            ),
            textTheme: myTextTheme,
            appBarTheme:
                const AppBarTheme(elevation: 0, foregroundColor: primaryColor),
          ),
          initialRoute: RestaurantListPage.routeName,
          routes: {
            HomePage.routeName :(context) =>const HomePage(),
            RestaurantListPage.routeName: (context) =>
                const RestaurantListPage(),
            RestaurantDetailPage.routeName: (context) => RestaurantDetailPage(
                id: ModalRoute.of(context)?.settings.arguments as String),
            SearchPage.routeName: (context) => SearchPage(
                query: ModalRoute.of(context)?.settings.arguments as String)
          },
        ));
  }
}
