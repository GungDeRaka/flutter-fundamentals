
import 'package:bfaf_restaurant_app/pages/restaurant_detail_page.dart';
import 'package:bfaf_restaurant_app/providers/restaurant_providers.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../common/style.dart';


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
              const SliverAppBar(
                pinned: true,
                // snap: _snap,
                floating: true,
                expandedHeight: 160.0,
                flexibleSpace: FlexibleSpaceBar(
                  titlePadding: EdgeInsets.only(left: 16, bottom: 16),
                  title: Text(
                    'Restaurant List',
                    style: TextStyle(
                      color: Colors.black,
                    ),
                  ),
                  background: FlutterLogo(),
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.only(left: 16, bottom: 16),
                  child: const Text(
                    'Recommendation restaurant for you!.',
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (BuildContext context, int index) {
                    final restaurant = state.result.restaurants[index];
                    return Container(
                      margin: const EdgeInsets.only(
                          left: 2, bottom: 4, right: 8, top: 4),
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 1.0,
                        ),
                        borderRadius: const BorderRadius.all(
                          Radius.circular(8.0),
                        ),
                      ),
                      child: ListTile(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RestaurantDetailPage(id: restaurant.id,),
                                
                              ));
                        },
                        minVerticalPadding: 0,
                        contentPadding:
                            const EdgeInsets.only(left: 4, right: 12),
                        leading: Hero(
                          tag: restaurant.id,
                          child: Image.network(
                            "https://restaurant-api.dicoding.dev/images/medium/${restaurant.pictureId}",
                            fit: BoxFit.fitWidth,
                            width: 92,
                          ),
                        ),
                        title: Text(
                          restaurant.name,
                          style: const TextStyle(
                            fontSize: 18.0,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        subtitle: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.pin_drop_outlined,
                              size: 20.0,
                            ),
                            Text(
                              restaurant.city,
                              style: const TextStyle(
                                fontSize: 16.0,
                              ),
                            ),
                          ],
                        ),
                        trailing: SizedBox(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.star,
                                size: 16.0,
                                color: Colors.yellow[800],
                              ),
                              Text(
                                "${restaurant.rating}",
                                style: const TextStyle(
                                  fontSize: 12.0,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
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
