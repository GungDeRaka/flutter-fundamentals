import 'package:bfaf_restaurant_app/common/style.dart';
import 'package:flutter/material.dart';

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
    return Container(
      margin: const EdgeInsets.only(
          left: 2, bottom: 4, right: 8, top: 4),
      decoration: BoxDecoration(
        border: Border.all(
          width: 1.0,
          color: primaryColor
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
            const EdgeInsets.only(left: 4, right: 16),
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
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: myTextTheme.titleMedium
        ),
        subtitle: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.pin_drop_outlined,
              size: 20.0,
              color: primaryColor,
            ),
            Text(
              restaurant.city,
              style: myTextTheme.bodyMedium
            ),
          ],
        ),
        trailing: SizedBox(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.star,
                size: 16.0,
                color: primaryColor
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
  }
}
