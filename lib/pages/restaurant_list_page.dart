import 'package:bfaf_restaurant_app/pages/search_restaurant_page.dart';
import 'package:bfaf_restaurant_app/utils/notification_helper.dart';
import '../providers/provider_export.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../common/style.dart';
import '../widgets/custom_tile.dart';

class RestaurantListPage extends StatelessWidget {
  RestaurantListPage({super.key});

  static String routeName = '/list';
  final NotificationHelper notificationHelper = NotificationHelper();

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
                      floating: true,
                      expandedHeight: 160.0,
                      flexibleSpace: FlexibleSpaceBar(
                        titlePadding:
                            const EdgeInsets.only(left: 16, bottom: 20),
                        title: Text('Restaurant List',
                            style: TextStyle(
                                fontStyle: myTextTheme.titleLarge!.fontStyle,
                                color: primaryColor)),
                        background: const FlutterLogo(),
                      ),
                    ),
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (BuildContext context, int index) {
                          final restaurant = state.result.restaurants[index];
                          if (state.state == ResultState.error) {
                            return const Text("");
                          } else {
                            return CustomTile(restaurant: restaurant);
                          }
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
      floatingActionButtonLocation: FloatingActionButtonLocation.miniStartFloat,
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            elevation: MediaQuery.of(context).size.height / 5,
            backgroundColor: secondaryColor,
            shape: const Border(
              right: BorderSide(color: primaryColor, width: 2),
              left: BorderSide(color: primaryColor, width: 2),
              top: BorderSide(color: primaryColor, width: 2),
            ),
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
                    Navigator.pushNamed(context, SearchPage.routeName,
                            arguments: query)
                        .whenComplete(() => Navigator.pop(context));
                  },
                  decoration: const InputDecoration(
                      suffixIcon: Icon(
                        Icons.search,
                        color: primaryColor,
                      ),
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.all(30),
                      labelText: 'Cari Restaurant..'),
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
