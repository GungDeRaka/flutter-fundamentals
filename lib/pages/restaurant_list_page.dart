import 'package:flutter/material.dart';

class RestaurantList extends StatelessWidget {
  const RestaurantList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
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
                  return Container(
                      color: index.isOdd ? Colors.white : Colors.black12,
                      height: 100.0,
                      child: ListTile(
                        isThreeLine: true,
                        leading: FlutterLogo(
                          size: 56,
                        ),
                        title: Text(
                          "text",
                          style: TextStyle(
                            fontSize: 28.0,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        subtitle: Column(
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.developer_board,
                                  size: 20.0,
                                ),
                                Text(
                                  "Location",
                                  style: TextStyle(
                                    fontSize: 14.0,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.developer_board,
                                  size: 20.0,
                                ),
                                Text(
                                  "Location",
                                  style: TextStyle(
                                    fontSize: 16.0,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ));
                },
                childCount: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
