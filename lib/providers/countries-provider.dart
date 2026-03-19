import 'dart:async';

import 'package:all_countries_api/model/country.dart';
import 'package:all_countries_api/service/country-api-service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CountriesController extends AsyncNotifier<List<Country>> {
  Timer? _timer;

  @override
  Future<List<Country>> build() {
    _startAutoRefresh();
    ref.onDispose(() => _timer?.cancel()); 
    return ApiService().fetchCountryData();
  }

  void _startAutoRefresh() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) => refresh());
  }


  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ApiService().fetchCountryData());
  }
}

final countriesController =
    AsyncNotifierProvider<CountriesController, List<Country>>(
  CountriesController.new,
);