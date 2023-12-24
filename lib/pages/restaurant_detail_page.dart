

import 'package:flutter/material.dart';

import '../models/restaurant_model.dart';

class RestaurantDetail extends StatelessWidget {
  const RestaurantDetail(
      {super.key,
      required this.name,
      required this.id,
      required this.pictureId,
      required this.description,
      required this.city,
      required this.rating,
      required this.foods,
      required this.drinks});

  final String name;
  final String id;
  final String pictureId;
  final String description;
  final String city;
  final String rating;
  final List<Drink> foods;
  final List<Drink> drinks;

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: SafeArea(
          child: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  SliverAppBar(
                      pinned: true,
                      floating: true,
                      expandedHeight: MediaQuery.of(context).size.width/1.6,
                      title: Text(
                        name,
                      ),
                      flexibleSpace: FlexibleSpaceBar(
                        background: Hero(
                          tag: id,
                          child: Image.network(
                            pictureId,
                            fit: BoxFit.fitWidth,opacity: const AlwaysStoppedAnimation(0.8),
                          ),
                        ),
                        titlePadding:
                            const EdgeInsets.only(left: 16, bottom: 16),
                      )),
                ];
              },
              body: ListView(
                padding: const EdgeInsets.only(top: 12, left: 12, right: 16),
                children: [
                  Text(
                    name,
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
                          city,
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
                        rating,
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
                    description,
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
                  menusDisplay(length: foods.length, menuName: foods),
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
                  menusDisplay(length: drinks.length, menuName: drinks)
                ],
              ))),
    );
  }

  Container menusDisplay({required int length, required List<Drink> menuName}) {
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
                image: DecorationImage(
                  image: NetworkImage(
                    pictureId,
                  ),
                  opacity: 0.5,
                  fit: BoxFit.cover,
                ),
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
                padding: const EdgeInsets.only(left: 4, bottom: 4,top: 2),
                decoration: BoxDecoration(
                  border: Border.all(
                    width: 0.8,
                    color: Colors.grey[600]!,
                  ),
                  borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(7),bottomRight: Radius.circular(7)),
                  color: Colors.blue,
                ),
                child: Text(
                  menuName[index].name,
                  maxLines: 1,
                  style: const TextStyle(
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    overflow: TextOverflow.ellipsis
                    
                  ),
                ),
              ),
            );
          },
        ));
  }
}
