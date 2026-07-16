// ignore_for_file: prefer_interpolation_to_compose_strings

import 'package:new_clean_architecture_riverpod_fintech/core/constants/app_urls.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/network/api_callback.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/enums/enum_data.dart';

class ApiEndpoint extends ServicesProvider {
  Future<dynamic> getRegisterCountry() async => await publicApiCall(apiEndPoint: AppUrls.registerCountry, method: Method.GET, params: {});
}
