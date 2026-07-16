import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../states/country_list_state.dart';
import '../providers/country_list_provider.dart';

class CountryListController extends Notifier<CountryListState> {
  @override
  CountryListState build() {
    return const CountryListState();
  }

  Future<void> fetchCountries() async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await ref.read(getCountriesUseCaseProvider)();

    result.fold(
      (error) => state = state.copyWith(isLoading: false, error: error),
      (data) => state = state.copyWith(isLoading: false, data: data),
    );
  }
}
