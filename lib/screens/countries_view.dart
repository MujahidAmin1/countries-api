import 'package:all_countries_api/providers/countries-provider.dart';
import 'package:all_countries_api/widgets/country-tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CountriesView extends ConsumerWidget {
  const CountriesView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var countriesData = ref.watch(countriesController);
    return Scaffold(
      appBar: AppBar(title: const Text('All Countries')),
      body: countriesData.when(
        data: (countries) {
          return ListView.builder(
            itemCount: countries.length,
            itemBuilder: (context, index) {
              final country = countries[index];
              return CountryTile(country: country);
            },
          );
        },
        error: (error, stackTrace) {
          return Center(child: Text('Error: $error'));
        },
        loading: () {
          return const Center(child: CircularProgressIndicator());
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(countriesController.notifier).refresh();
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
