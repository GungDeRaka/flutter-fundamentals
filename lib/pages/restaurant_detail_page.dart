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
  late RestaurantDetail restaurantDetail;
  Future<RestaurantDetail> _result() async {
    restaurantDetail = await ApiService().fetchDetail(widget.id);

    return restaurantDetail;
  }

  @override
  void initState() {
    super.initState();
    _result();
  }

  @override
  Widget build(BuildContext context) {
    // print(_result);
    return Scaffold(
        body: FutureBuilder<RestaurantDetail>(
            future: _result(),
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(
                    child: CircularProgressIndicator(
                  color: secondaryColor,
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
                            Text(
                              myResto.name,
                              style: const TextStyle(
                                fontSize: 24.0,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.pin_drop_outlined,
                                    size: 20.0,
                                  ),
                                  Text(
                                    myResto.city,
                                    style: const TextStyle(
                                      fontSize: 16.0,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  size: 20.0,
                                  color: Colors.yellow[800],
                                ),
                                Text(
                                  myResto.rating.toString(),
                                  style: const TextStyle(
                                    fontSize: 16.0,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              color: Colors.grey[500],
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 8),
                              child: Text(
                                "Description",
                                style: TextStyle(
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Text(
                              myResto.description,
                              style: const TextStyle(
                                fontSize: 13.0,
                              ),
                            ),
                            Divider(
                              color: Colors.grey[500],
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 8),
                              child: Text(
                                "Menus",
                                style: TextStyle(
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const Text(
                              "Foods: ",
                              style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            menusDisplay(
                                length: snapshot.data!.restaurant.menus.foods.length,
                                menuName: snapshot.data!.restaurant.menus.foods),
                            const SizedBox(
                              height: 8,
                            ),
                            const Text(
                              "Drinks: ",
                              style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            menusDisplay(
                                length: snapshot.data!.restaurant.menus.drinks.length,
                                menuName: snapshot.data!.restaurant.menus.drinks)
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
        height: 100,
        color: Colors.grey[100],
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
                border: Border.all(
                  width: 1.0,
                  color: Colors.grey[800]!,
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
                    color: Colors.grey[600]!,
                  ),
                  borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(7),
                      bottomRight: Radius.circular(7)),
                  color: Colors.blue,
                ),
                child: Text(
                  menuName[index].name,
                  maxLines: 1,
                  style: const TextStyle(
                      fontSize: 12.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      overflow: TextOverflow.ellipsis),
                ),
              ),
            );
          },
        ));
  }
}
