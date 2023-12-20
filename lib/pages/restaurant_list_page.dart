import 'dart:convert';

import 'package:bfaf_restaurant_app/pages/restaurant_detail_page.dart';
import 'package:flutter/material.dart';

class RestaurantListPage extends StatelessWidget {
  const RestaurantListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: FutureBuilder(
              future: DefaultAssetBundle.of(context)
                  .loadString('assets/local_restaurant.json'),
              builder: (context, snapshot) {
                final data = json.decode(snapshot.data!);

                return CustomScrollView(
                  slivers: <Widget>[
                    const SliverAppBar(
                      pinned: true,
                      // snap: _snap,
                      floating: true,
                      expandedHeight: 160.0,
                      flexibleSpace: FlexibleSpaceBar(
                        titlePadding: EdgeInsets.only(left: 16, bottom: 16),
                        title: Text('Restaurant List'),
                        background: FlutterLogo(),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Container(
                        color: Colors.blue,
                        padding: const EdgeInsets.only(left: 16, bottom: 16),
                        child: const Text(
                          'Recommendation restaurant for you!.',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (BuildContext context, int index) {
                          final item = data['restaurants'][index];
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
                                Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => RestaurantDetail(
                                      name: item['name'],
                                      id: item['id'],
                                      pictureId: item['pictureId'],
                                      description: item["description"],
                                      city: item['city'],
                                      rating: item['rating'].toString(),
                                      foods: item['menus']['foods'],
                                      drinks: item['menus']['drinks']),
                                ));
                              },
                              minVerticalPadding: 0,
                              contentPadding: const EdgeInsets.only(left: 4,right: 12),
                              leading: Hero(
                                tag: item['id'].toString(),
                                child: Image.network(
                                  "${item['pictureId']}",
                                  fit: BoxFit.fitWidth,
                                  width: 100,
                                ),
                              ),
                              title: Text(
                                "${item['name']}",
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
                                    "${item['city']}",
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
                                      "${item['rating']}",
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
                        childCount: data['restaurants'].length,
                      ),
                    ),
                  ],
                );
              })),
    );
  }
}
