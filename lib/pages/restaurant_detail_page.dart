import 'package:bfaf_restaurant_app/data/api/api_service.dart';

import 'package:flutter/material.dart';

import '../common/style.dart';
import '../data/models/restaurant_detail_model.dart';

class RestaurantDetailPage extends StatefulWidget {
  const RestaurantDetailPage({
    super.key,
    required this.id,
  });

  final String id;

  @override
  State<RestaurantDetailPage> createState() => _RestaurantDetailPageState();
}

class _RestaurantDetailPageState extends State<RestaurantDetailPage> {
  late Future<RestaurantDetail> _result;

  @override
  void initState() {
    super.initState();
    _result = ApiService().fetchDetail(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    // print(_result);
    return Scaffold(
        body: FutureBuilder<RestaurantDetail>(
            future: _result,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(
                    child: CircularProgressIndicator(
                  color: primaryColor,
                ));
              } else if (snapshot.hasData) {
                final myResto = snapshot.data!.restaurant;
                return SafeArea(
                    child: NestedScrollView(
                        headerSliverBuilder: (context, innerBoxIsScrolled) {
                          return [
                            SliverAppBar(
                                pinned: true,
                                floating: true,
                                expandedHeight:
                                    MediaQuery.of(context).size.width / 1.6,
                                title: Text(
                                  myResto.name,
                                  style: myTextTheme.titleLarge,
                                ),
                                flexibleSpace: FlexibleSpaceBar(
                                  background: Hero(
                                    tag: myResto.id,
                                    child: Image.network(
                                      "https://restaurant-api.dicoding.dev/images/medium/${myResto.pictureId}",
                                      fit: BoxFit.fitWidth,
                                      opacity:
                                          const AlwaysStoppedAnimation(0.8),
                                    ),
                                  ),
                                  titlePadding: const EdgeInsets.only(
                                      left: 16, bottom: 16),
                                ))
                          ];
                        },
                        body: ListView(
                          padding: const EdgeInsets.only(
                              top: 12, left: 12, right: 16),
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Text(
                                  myResto.name,
                                  style: myTextTheme.titleLarge,
                                ),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      size: 20.0,
                                      color: primaryColor,
                                    ),
                                    Text(myResto.rating.toString(),
                                        style: myTextTheme.bodyMedium),
                                  ],
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 4, horizontal: 2),
                              child: Text(
                                "Address:\n${myResto.address}, ${myResto.city}",
                                style: myTextTheme.bodyMedium,
                                maxLines: 4,
                                overflow: TextOverflow.visible,
                              ),
                            ),
                            const Divider(
                              color: primaryColor,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Text("Description",
                                  style: myTextTheme.titleMedium),
                            ),
                            Text(myResto.description,
                                style: myTextTheme.bodySmall),
                            const Divider(
                              color: primaryColor,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child:
                                  Text("Menus", style: myTextTheme.titleMedium),
                            ),
                            Text("Foods: ", style: myTextTheme.bodyMedium),
                            menusDisplay(
                                length: snapshot
                                    .data!.restaurant.menus.foods.length,
                                menuName:
                                    snapshot.data!.restaurant.menus.foods),
                            const SizedBox(
                              height: 4,
                            ),
                            Text("Drinks: ", style: myTextTheme.bodyMedium),
                            menusDisplay(
                                length: snapshot
                                    .data!.restaurant.menus.drinks.length,
                                menuName:
                                    snapshot.data!.restaurant.menus.drinks)
                          ],
                        )));
              } else if (snapshot.hasError) {
                return Material(
                    child: Center(child: Text(snapshot.error.toString())));
              } else {
                return const Material(child: Text(''));
              }
            }));
  }

  Container menusDisplay(
      {required int length, required List<Category> menuName}) {
    return Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        height: 60,
        decoration: const BoxDecoration(
          // color: secondaryColor,
          borderRadius: BorderRadius.all(
            Radius.circular(12.0),
          ),
        ),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.all(8),
          itemCount: length,
          itemBuilder: (context, index) {
            return Container(
              alignment: Alignment.bottomLeft,
              margin: const EdgeInsets.only(right: 4),
              // height: 60,
              width: 120,
              decoration: BoxDecoration(
                color: primaryColor,
                border: Border.all(
                  width: 1.0,
                  color: primaryColor,
                ),
                borderRadius: const BorderRadius.all(
                  Radius.circular(8.0),
                ),
              ),
              child: Container(
                width: 120,
                padding: const EdgeInsets.only(left: 4, bottom: 4, top: 2),
                decoration: BoxDecoration(
                  border: Border.all(
                    width: 0.8,
                    color: primaryColor,
                  ),
                  borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(7),
                      bottomRight: Radius.circular(7)),
                  color: secondaryColor,
                ),
                child: Text(menuName[index].name,
                    maxLines: 1, style: myTextTheme.bodySmall),
              ),
            );
          },
        ));
  }
}
