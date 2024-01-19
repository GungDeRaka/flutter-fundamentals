import 'package:bfaf_restaurant_app/common/style.dart';
import 'package:bfaf_restaurant_app/providers/restaurant_providers.dart';
import 'package:bfaf_restaurant_app/providers/search_provider.dart';
import 'package:bfaf_restaurant_app/widgets/custom_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/api/api_service.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key, required this.query});
  final String query;
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SearchProvider>(
      create: (_) =>
          SearchProvider(apiService: ApiService(), query: widget.query),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Search Restaurants'),
        ),
        body: Consumer<SearchProvider>(builder: (context, search, _) {
          final state = search.state;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: searchController,
                  decoration: const InputDecoration(
                    hintText: 'Enter restaurant name...',
                  ),
                  onSubmitted: (value) {
                    search.performSearch(searchController.text);
                  },
                ),
              ),
              Expanded(
                child: (state == ResultState.noData)
                    ? Center(
                        child: Material(
                          child: Text(search.message),
                        ),
                      )
                    : (state == ResultState.loading)
                        ? const Center(
                            child: CircularProgressIndicator(
                            color: secondaryColor,
                          ))
                        : (state == ResultState.hasData)
                            ? ListView.builder(
                                itemCount:
                                    search.searchResults.restaurants.length,
                                itemBuilder: (context, index) {
                                  return CustomTile(
                                    restaurant:
                                        search.searchResults.restaurants[index],
                                  );
                                })
                            : (state == ResultState.error)
                                ? Center(
                                    child: Material(
                                      child: Text(search.message),
                                    ),
                                  )
                                : const Center(
                                    child: Text("Ketik untuk cari Restaurant!"),
                                  ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
