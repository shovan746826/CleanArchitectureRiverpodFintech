import '../models/country_model.dart';

import 'package:new_clean_architecture_riverpod_fintech/core/network/api_endpoint.dart';

abstract class CountryRemoteDataSource {
  Future<List<CountryModel>> getCountries();
}

class CountryRemoteDataSourceImpl implements CountryRemoteDataSource {
  CountryRemoteDataSourceImpl();

  @override
  Future<List<CountryModel>> getCountries() async {
    final response = await ApiEndpoint().getRegisterCountry();
    
    // The publicApiCall method in ApiEndpoint returns the parsed Map directly,
    // so `response` is a Map<String, dynamic> containing the response data.
    if (response != null && response is Map<String, dynamic>) {
      if (response['countries'] != null) {
        final List<dynamic> countriesJson = response['countries'];
        return countriesJson.map((json) => CountryModel.fromJson(json)).toList();
      }
    }
    throw Exception('Failed to load countries');
  }
}
