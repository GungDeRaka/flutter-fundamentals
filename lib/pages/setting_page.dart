import 'package:bfaf_restaurant_app/providers/preference_provider.dart';
import 'package:bfaf_restaurant_app/providers/scheduling_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Settings"),
        ),
        body: Consumer<SchedulingProvider>(builder: (context, provider, _) {
          return Consumer<PreferencesProvider>(builder: (context, pref, _) {
            return ListView(
              children: [
                SwitchListTile(
                    title: Text("Daily's Restaurants recommendation"),
                    value: pref.isDailyNewsActive,
                    onChanged: (value) {
                      provider.scheduledRestaurants(value);
                      pref.enableDailyNews(value);
                    })
              ],
            );
          });
        }));
  }
}
