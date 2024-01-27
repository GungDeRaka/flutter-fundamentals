import 'package:bfaf_restaurant_app/common/style.dart';
import 'package:bfaf_restaurant_app/providers/provider_export.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/models/retaurants_model.dart';
import '../pages/restaurant_detail_page.dart';

class CustomTile extends StatelessWidget {
  const CustomTile({
    super.key,
    required this.restaurant,
  });

  final RestaurantElement restaurant;

  @override
  Widget build(BuildContext context) {
    return Consumer<DatabaseProvider>(builder: (context, db, _) {
      return FutureBuilder<bool>(
          future: db.isFavourited(restaurant.id),
          builder: (context, snapshot) {
            var isFavourited = snapshot.data ?? false;
            return Container(
                margin:
                    const EdgeInsets.only(left: 2, bottom: 4, right: 8, top: 4),
                decoration: BoxDecoration(
                  border: Border.all(width: 1.0, color: primaryColor),
                  borderRadius: const BorderRadius.all(
                    Radius.circular(8.0),
                  ),
                ),
                child: ListTile(
                  onTap: () {
                    Navigator.pushNamed(context, RestaurantDetailPage.routeName,
                        arguments: restaurant.id,);
                  },
                  // isThreeLine: true,
                  minVerticalPadding: 0,
                  contentPadding: const EdgeInsets.only(
                      left: 4, right: 20, top: 8, bottom: 8),
                  leading: Hero(
                    tag: restaurant.id,
                    child: Image.network(
                      "https://restaurant-api.dicoding.dev/images/medium/${restaurant.pictureId}",
                      fit: BoxFit.fitWidth,
                      width: 92,
                    ),
                  ),
                  title: Text(restaurant.name,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: myTextTheme.titleMedium),
                  subtitle: Row(
                    // mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.pin_drop_outlined,
                            size: 16.0,
                            color: primaryColor,
                          ),
                          Text("${restaurant.city}  |  ",
                              style: myTextTheme.bodyMedium),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star,
                              size: 16.0, color: primaryColor),
                          Text(
                            "${restaurant.rating}",
                            style: const TextStyle(
                              fontSize: 12.0,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  trailing: isFavourited
                      ? IconButton(
                          icon:
                              Icon(Icons.favorite, size: 28.0, color: primaryColor),
                          onPressed: () {
                            db.removeFavourite(restaurant.id);
                          },
                        )
                      : IconButton(
                          icon: Icon(Icons.favorite_border,
                              size: 28.0, color: primaryColor),
                          onPressed: () {
                            db.addFavourite(restaurant);
                          },
                        ),
                ));
          });
    });
  }
}
