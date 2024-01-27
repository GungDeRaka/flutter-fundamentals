import 'package:bfaf_restaurant_app/data/api/api_service.dart';
import 'package:bfaf_restaurant_app/providers/provider_export.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../common/style.dart';
import '../data/models/restaurant_detail_model.dart';

class RestaurantDetailPage extends StatelessWidget {
  const RestaurantDetailPage({
    super.key,
    required this.id,
  });

  static String routeName = '/detail';

  final String id;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<DetailProvider>(
      create: (context) => DetailProvider(id: id, apiService: ApiService()),
      child: Scaffold(
        body: Consumer<DetailProvider>(builder: (context, detail, _) {
          switch (detail.state) {
            case ResultState.loading:
              return const Center(
                  child: CircularProgressIndicator(
                color: primaryColor,
              ));
            case ResultState.noData:
              return Material(
                  child: Center(child: Text(detail.message.toString())));
            case ResultState.hasData:
              final myResto = detail.detailResult.restaurant;
              return SafeArea(
                child: NestedScrollView(
                  headerSliverBuilder: (context, innerBoxIsScrolled) {
                    return [
                      FutureBuilder<bool>(
                          future:
                              context.read<DatabaseProvider>().isFavourited(id),
                          builder: (context, snapshot) {
                            var isFavourited = snapshot.data ?? false;
                            return SliverAppBar(
                                pinned: true,
                                floating: true,
                                expandedHeight:
                                    MediaQuery.of(context).size.width / 1.6,
                                actions: [
                                  ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                          shape: const CircleBorder()),
                                      onPressed: () {
                                        var size = MediaQuery.of(context).size;
                                        showMenu(
                                            context: context,
                                            position: RelativeRect.fromSize(
                                                Rect.fromLTWH(
                                                    size.width, 0, 0, 0),
                                                Size(40, 40)),
                                            items: [
                                              const PopupMenuItem(
                                                  child: Text(
                                                      "Maaf banget, Anda tidak dapat mengubah nilai tombol \"Favorit\" pada halaman ini 😁.")),
                                              PopupMenuItem(
                                                  child: Text(isFavourited
                                                      ? "Kembali ke halaman sebelumnya untuk menghapus Restaurant dari daftar Favorit. "
                                                      : "Kembali ke halaman sebelumnya untuk manambahkan Restaurant ke daftar Favorit. ")),
                                            ]);
                                      },
                                      child: Icon(isFavourited
                                          ? Icons.favorite
                                          : Icons.favorite_outline))
                                ],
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
                                ));
                          })
                    ];
                  },
                  body: ListView(
                    padding:
                        const EdgeInsets.only(top: 12, left: 12, right: 16),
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
                        child:
                            Text("Description", style: myTextTheme.titleMedium),
                      ),
                      Text(myResto.description, style: myTextTheme.bodySmall),
                      const Divider(
                        color: primaryColor,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text("Menus", style: myTextTheme.titleMedium),
                      ),
                      Text("Foods: ", style: myTextTheme.bodyMedium),
                      menusDisplay(
                          length: myResto.menus.foods.length,
                          menuName: myResto.menus.foods),
                      const SizedBox(
                        height: 4,
                      ),
                      Text("Drinks: ", style: myTextTheme.bodyMedium),
                      menusDisplay(
                          length: myResto.menus.drinks.length,
                          menuName: myResto.menus.drinks),
                      const SizedBox(
                        height: 8,
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 12),
                        height: MediaQuery.of(context).size.height / 3,
                        decoration: BoxDecoration(
                            borderRadius: const BorderRadius.all(
                              Radius.circular(12.0),
                            ),
                            border: Border.all(
                              width: 1.0,
                              color: primaryColor,
                            ),
                            color: secondaryColor),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Ulasan pembeli:",
                                style: myTextTheme.titleMedium),
                            const SizedBox(
                              height: 4,
                            ),
                            Expanded(
                                child: detail.isDetailFetched
                                    ? ListView.builder(
                                        itemBuilder: (context, index) {
                                          final review = detail
                                              .detailResult
                                              .restaurant
                                              .customerReviews[index];
                                          return Container(
                                            margin:
                                                const EdgeInsets.only(top: 8),
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  const BorderRadius.all(
                                                Radius.circular(4.0),
                                              ),
                                              border: Border.all(
                                                width: 1.0,
                                                color: primaryColor,
                                              ),
                                              color:primaryColor.withOpacity(0.9),
                                            ),
                                            child: RichText(
                                                text: TextSpan(children: [
                                              TextSpan(
                                                  text: "${review.name}:\n",
                                                  style: myTextTheme.bodyLarge,
                                                  children: [
                                                    TextSpan(
                                                      text:
                                                          "(${review.date})\n",
                                                      style: myTextTheme
                                                          .labelSmall,
                                                    ),
                                                  ]),
                                              TextSpan(
                                                text: review.review,
                                                style: myTextTheme.bodyMedium,
                                              ),
                                            ])),
                                          );
                                        },
                                        itemCount:
                                            myResto.customerReviews.length)
                                    : const Center(
                                        child: CircularProgressIndicator(
                                        color: primaryColor,
                                      )))
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              );
            case ResultState.error:
              return const Material(
                  child: Center(
                      child: Text(
                "Problem occurs, check connection or reload this page",
                textAlign: TextAlign.center,
              )));
            default:
              return const Material(child: Text(''));
          }
        }),
        floatingActionButton: Consumer<DetailProvider>(
          builder: (context, state, _) {
            return FloatingActionButton(
              onPressed: () {
                showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    elevation: MediaQuery.of(context).size.height / 9,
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
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              onChanged: (value) {
                                state.name = value;
                              },
                              decoration: const InputDecoration(
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.all(12),
                                  labelText: 'Ketik Nama'),
                            ),
                            const SizedBox(
                              height: 8.0,
                            ),
                            TextField(
                              onChanged: (value) {
                                state.review = value;
                              },
                              decoration: const InputDecoration(
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.all(20),
                                  labelText:
                                      'Beri ulasan tentang resto kami..'),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: secondaryColor,
                              ),
                              onPressed: () {
                                if (state.name.isEmpty & state.review.isEmpty) {
                                  showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AlertDialog(
                                          title: Text(
                                            'Kolom Nama dan ulasan tidak boleh kosong',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium,
                                          ),
                                          actions: [
                                            TextButton(
                                                onPressed: () {
                                                  Navigator.pop(context);
                                                },
                                                child: Text(
                                                  'OK',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyLarge,
                                                ))
                                          ],
                                        );
                                      });
                                } else {
                                  state.fetchReview().whenComplete(() {
                                    state.name = '';
                                    state.review = '';
                                  });
                                  Navigator.pop(context);
                                }
                              },
                              child: Text(
                                "Save",
                                style: myTextTheme.labelSmall,
                              ),
                            ),
                          ],
                        ),
                      );
                    });
              },
              backgroundColor: secondaryColor,
              child: const Icon(
                Icons.comment,
                size: 24.0,
                color: primaryColor,
              ),
            );
          },
        ),
      ),
    );
  }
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
