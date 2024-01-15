import 'package:bfaf_restaurant_app/providers/restaurant_providers.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../common/style.dart';
import '../widgets/custom_tile.dart';


class RestaurantListPage extends StatelessWidget {
  const RestaurantListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(
        child: Consumer<RestaurantProvider>(builder: (context, state, _) {
      switch (state.state) {
        case ResultState.loading:
          // TODO: Handle this case.
          return const Center(
              child: CircularProgressIndicator(
            color: secondaryColor,
          ));
        case ResultState.noData:
          return Center(
            child: Material(
              child: Text(state.message),
            ),
          );
        
        case ResultState.hasData:
          return CustomScrollView(
            slivers: <Widget>[
              SliverAppBar(
                pinned: true,
                // snap: _snap,
                floating: true,
                expandedHeight: 160.0,
                flexibleSpace: FlexibleSpaceBar(
                  titlePadding:const EdgeInsets.only(left: 16, bottom: 20),
                  title: Text(
                    'Restaurant List',
                    style: myTextTheme.titleLarge
                  ),
                  background: FlutterLogo(),
                ),
              ),

              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (BuildContext context, int index) {
                    final restaurant = state.result.restaurants[index];
                    return CustomTile(restaurant: restaurant);
                  },
                  childCount: state.result.restaurants.length,
                ),
              ),
            ],
          );

        // TODO: Handle this case.
        case ResultState.error:
         
          return Center(
            child: Material(
              child: Text(state.message),
            ),
          );
        default:
          return const Material(child: Text(''));
      }
    })));
  }
}

