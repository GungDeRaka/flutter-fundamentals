import 'package:bfaf_restaurant_app/pages/search_restaurant_page.dart';
import 'package:bfaf_restaurant_app/providers/restaurant_providers.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../common/style.dart';
import '../widgets/custom_tile.dart';

class RestaurantListPage extends StatelessWidget {
  const RestaurantListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<RestaurantProvider>(
          builder: (context, state, _) {
            switch (state.state) {
              case ResultState.loading:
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
                        titlePadding:
                            const EdgeInsets.only(left: 16, bottom: 20),
                        title: Text('Restaurant List',
                            style: myTextTheme.titleLarge),
                        background: const FlutterLogo(),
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
              case ResultState.error:
                return Center(
                  child: Material(
                    child: Text(state.message),
                  ),
                );
              default:
                return const Material(child: Text(''));
            }
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            elevation: MediaQuery.of(context).size.height / 5,
            // useSafeArea: true,
            backgroundColor: secondaryColor,
            shape: Border.all(style: BorderStyle.solid),
            builder: (context) {
              return Container(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom),
                margin: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(
                    Radius.circular(12.0),
                  ),
                ),
                child: TextField(
                  onSubmitted: (String? query) {
                    Navigator.of(context)
                        .push(MaterialPageRoute(
                          builder: (context) => SearchPage(
                            query: query!,
                          ),
                        ))
                        .then((value) => Navigator.pop(context));
                  },
                  decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.all(30),
                      labelText: 'Ketik di sini'),
                ),
              );
            },
          );
        },
        backgroundColor: secondaryColor,
        child: const Icon(
          Icons.search,
          size: 24.0,
          color: primaryColor,
        ),
      ),
    );
  }
}
