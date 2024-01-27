import 'package:bfaf_restaurant_app/pages/favourite_restaurant_page.dart';
import 'package:bfaf_restaurant_app/pages/restaurant_list_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  static String routeName = '/home';
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;
  List<BottomNavigationBarItem> items = const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
    BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favourite"),
  ];
  List<Widget> pages = const [RestaurantListPage(), FavouritePage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        items: items,
        currentIndex: index,
        onTap: (value) {
          setState(() {
            index=value;
          });
        },
      ),
      

    );
  }
}
