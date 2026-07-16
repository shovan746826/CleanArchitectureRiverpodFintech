import '../../domain/entities/country_entity.dart';

class CountryModel extends CountryEntity {
  const CountryModel({
    required super.id,
    required super.isoCode,
    required super.name,
    required super.callingCode,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      id: json['countryID'] ?? 0,
      isoCode: json['isoCode'] ?? '',
      name: json['name'] ?? '',
      callingCode: json['callingCode'] ?? '',
    );
  }
}
