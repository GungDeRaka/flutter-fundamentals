import 'dart:convert';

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
                    SliverAppBar(
                      pinned: true,
                      // snap: _snap,
                      floating: true,
                      expandedHeight: 160.0,
                      flexibleSpace: const FlexibleSpaceBar(
                        titlePadding: EdgeInsets.only(left: 16, bottom: 16),
                        title: Text('Restaurant List'),
                        background: FlutterLogo(),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Container(
                        color: Colors.blue,
                        padding: EdgeInsets.only(left: 16, bottom: 16),
                        child: Text(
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
                          return ListTile(
                            onTap: () {
                              Navigator.pushNamed(context, '/detailPage');
                            },
                            minVerticalPadding: 0,
                            tileColor: Colors.grey[300],
                            isThreeLine: true,
                            leading: Image.network(
                              "${item['pictureId']}",
                              fit: BoxFit.fitWidth,
                            ),
                            title: Text(
                              "${item['name']}",
                              style: TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            subtitle: Column(
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.pin_drop_outlined,
                                      size: 20.0,
                                    ),
                                    Text(
                                      "${item['city']}",
                                      style: TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      size: 20.0,
                                      color: Colors.yellow,
                                    ),
                                    Text(
                                      "${item['rating']}",
                                      style: TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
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
