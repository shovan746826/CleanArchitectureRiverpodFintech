/// Map of calling code -> (min digits, max digits) for mobile numbers.
const Map<String, (int min, int max)> callingCodeMobileDigits = {
  // South Asia
  '+88': (11, 11), // Bangladesh
  '+91':  (10, 11), // India
  '+92':  (10, 11), // Pakistan
  '+94':  (9, 10),  // Sri Lanka
  '+977': (10, 11), // Nepal

  // Europe
  '+30':  (10, 11), // Greece
  '+31':  (9, 10),  // Netherlands
  '+32':  (9, 10),  // Belgium
  '+33':  (9, 10),  // France
  '+34':  (9, 10),  // Spain
  '+36':  (9, 10),  // Hungary
  '+39':  (9, 11),  // Italy
  '+40':  (9, 10),  // Romania
  '+41':  (9, 10),  // Switzerland
  '+43':  (10, 12), // Austria
  '+44':  (10, 11), // United Kingdom
  '+45':  (8, 9),   // Denmark
  '+46':  (9, 10),  // Sweden
  '+47':  (8, 9),   // Norway
  '+48':  (9, 10),  // Poland
  '+49':  (10, 12), // Germany
  '+351': (9, 10),  // Portugal
  '+352': (9, 10),  // Luxembourg
  '+353': (9, 10),  // Ireland
  '+354': (7, 8),   // Iceland
  '+355': (9, 10),  // Albania
  '+356': (8, 9),   // Malta
  '+357': (8, 8),   // Cyprus — FIXED, main app use case, no buffer
  '+358': (9, 11),  // Finland
  '+359': (9, 10),  // Bulgaria
  '+370': (8, 9),   // Lithuania
  '+371': (8, 9),   // Latvia
  '+372': (7, 9),   // Estonia
  '+373': (8, 9),   // Moldova
  '+374': (8, 9),   // Armenia
  '+375': (9, 10),  // Belarus
  '+376': (6, 7),   // Andorra
  '+377': (8, 9),   // Monaco
  '+378': (6, 9),   // San Marino
  '+380': (9, 10),  // Ukraine
  '+381': (8, 10),  // Serbia
  '+382': (8, 9),   // Montenegro
  '+383': (8, 9),   // Kosovo
  '+385': (9, 10),  // Croatia
  '+386': (8, 9),   // Slovenia
  '+387': (8, 9),   // Bosnia
  '+389': (8, 9),   // North Macedonia
  '+420': (9, 10),  // Czech Republic
  '+421': (9, 10),  // Slovakia
  '+423': (7, 8),   // Liechtenstein
};

/// Result wrapper for phone length validation.
class PhoneValidationResult {
  final bool isValid;
  final String? message;

  const PhoneValidationResult({required this.isValid, this.message});
}

/// Validates a mobile number's digit length against the expected
/// range for the given calling code.
PhoneValidationResult validateMobileLength(String callingCode, String nationalNumber) {
  final range = callingCodeMobileDigits[callingCode];

  if (range == null) {
    return const PhoneValidationResult(
      isValid: false,
      message: 'This country code is not supported.',
    );
  }

  final digitsOnly = nationalNumber.replaceAll(RegExp(r'\D'), '');
  final min = range.$1;
  final max = range.$2;

  if (digitsOnly.isEmpty) {
    return const PhoneValidationResult(
      isValid: false,
      message: 'Please enter a phone number.',
    );
  }

  if (digitsOnly.length < min || digitsOnly.length > max) {
    final expected = min == max ? '$min digits' : '$min-$max digits';
    return PhoneValidationResult(
      isValid: false,
      message: 'Invalid number length. $callingCode requires $expected.',
    );
  }

  return const PhoneValidationResult(isValid: true, message: null);
}