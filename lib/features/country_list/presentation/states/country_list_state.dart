import '../../domain/entities/country_entity.dart';

class CountryListState {
  final bool isLoading;
  final List<CountryEntity>? data;
  final String? error;

  const CountryListState({
    this.isLoading = false,
    this.data,
    this.error,
  });

  CountryListState copyWith({
    bool? isLoading,
    List<CountryEntity>? data,
    String? error,
  }) {
    return CountryListState(
      isLoading: isLoading ?? this.isLoading,
      data: data ?? this.data,
      error: error ?? this.error,
    );
  }
}
