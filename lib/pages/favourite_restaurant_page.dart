import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../common/style.dart';
import '../providers/provider_export.dart';
import '../widgets/custom_tile.dart';

class FavouritePage extends StatelessWidget {
  static String routeName = '/favouritePage';
  const FavouritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Your Favourite Restaurant(s)"),
        ),
        body: Consumer<DatabaseProvider>(builder: (context, db, child) {
          var state = db.state;
          return Column(
            children: [
              Container(
                alignment: Alignment.center,
                child:const Icon(
                  Icons.bookmark_outline_rounded,
                  size: 100,
                  color: primaryColor,
                ),
                color: secondaryColor,
              ),
              Expanded(
                child: (state == ResultState.noData)
                    ? Center(
                        child: Material(
                          child: Text(db.message),
                        ),
                      )
                    : (state == ResultState.loading)
                        ? const Center(
                            child: CircularProgressIndicator(
                            color: secondaryColor,
                          ))
                        : (state == ResultState.hasData)
                            ? ListView.builder(
                              
                                itemCount: db.favourites.length,
                                itemBuilder: (context, index) {
                                  return CustomTile(
                                    restaurant: db.favourites[index],
                                  );
                                })
                            : (state == ResultState.error)
                                ? Center(
                                    child: Material(
                                      child: Text(db.message),
                                    ),
                                  )
                                : const Center(
                                    child: Text(
                                        "Anda belum memilik Restaurant yang Anda sukai!"),
                                  ),
              )
            ],
          );
        }));
  }
}
