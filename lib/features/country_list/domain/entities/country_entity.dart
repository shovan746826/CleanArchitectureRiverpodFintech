class CountryEntity {
  final int id;
  final String isoCode;
  final String name;
  final String callingCode;

  const CountryEntity({
    required this.id,
    required this.isoCode,
    required this.name,
    required this.callingCode,
  });
}
