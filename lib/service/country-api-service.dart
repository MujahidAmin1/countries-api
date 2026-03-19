import 'dart:developer';

import 'package:all_countries_api/model/country.dart';
import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();
  final String url = "https://www.apicountries.com/countries";

  Future<List<Country>> fetchCountryData() async {
    try {
      final response = await _dio.get(url);
      final List<dynamic> dataList = response.data
      ;
      final List<Country> countries = dataList
          .map((json) => Country.fromJson(json as Map<String, dynamic>))
          .toList();

      return countries;
    } catch (e, stackTrace) {
      log('Failed to fetch countries: $e', stackTrace: stackTrace);
      rethrow;
    }
  }
}