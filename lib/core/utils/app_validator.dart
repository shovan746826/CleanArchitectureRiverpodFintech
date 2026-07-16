import 'package:flutter/services.dart';

class AppFieldValidator {

  static final _emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  static final nameRegx = RegExp(r'^[a-zA-Z\s]+$');
  static final nameFormatter = FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z\s]"));
 
  static bool _isValidEmail(String email) {
    return _emailRegex.hasMatch(email);
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email';
    } else if (!_isValidEmail(value.trim())) {
      return 'Please enter a valid email (name@example.com)';
    }
    return null;
  }


 static String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your password';
    }
    // else if (value.trim().length < 6) {
    //   return 'Password must be at least 6 characters';
    // }
    return null;
 }

//  static String? newValidatePassword(String? value) {
//     if (value == null || value.trim().isEmpty) {
//       return 'Please enter your password';
//     }else if (value.trim().length < 4) {
//       return 'Password must be at least 4 characters';
//     }
//    return null;
//  }


/*
static String? newValidatePasswords(String? value) {
  final password = value?.trim() ?? '';

  const example = ''; //Example: Nec@2026Pay

  if (password.isEmpty) {
    return 'Please enter your password. $example';
  }

  if (password.length < 8) {
    return 'Password must be at least 8 characters. $example';
  }

  if (password.length > 20) {
    return 'Password must not be more than 20 characters. $example';
  }

  if (password.contains(' ')) {
    return 'Password must not contain spaces. $example';
  }

  final hasUppercase = RegExp(r'[A-Z]').hasMatch(password);
  final hasLowercase = RegExp(r'[a-z]').hasMatch(password);
  final hasNumber = RegExp(r'[0-9]').hasMatch(password);
  final hasSpecialCharacter =
      RegExp(r'[!@#$%^&*(),.?":{}|<>_\-+=/\\[\]`~;]').hasMatch(password);

  if (!hasUppercase) {
    return 'Password must contain at least one uppercase letter. $example';
  }

  if (!hasLowercase) {
    return 'Password must contain at least one lowercase letter. $example';
  }

  if (!hasNumber) {
    return 'Password must contain at least one number. $example';
  }

  if (!hasSpecialCharacter) {
    return 'Password must contain at least one special character. $example';
  }

  final allSameCharacter = RegExp(r'^(.)\1+$').hasMatch(password);
  if (allSameCharacter) {
    return 'Password cannot contain only repeated characters. $example';
  }

  final repeatedCharacter = RegExp(r'(.)\1{3,}').hasMatch(password);
  if (repeatedCharacter) {
    return 'Password cannot contain 4 repeated characters in a row. $example';
  }

  return null;
}
*/

static String? newValidatePassword(String? value) {
  final password = value ?? '';

  if (password.isEmpty) {
    return 'Please enter your password.';
  }

  if (password.length < 8) {
    return 'Password must be at least 8 characters.';
  }

  if (password.length > 20) {
    return 'Password must not be more than 20 characters.';
  }

  if (password.contains(RegExp(r'\s'))) {
    return 'Password must not contain spaces.';
  }

  if (!RegExp(r'[A-Z]').hasMatch(password)) {
    return 'Password must contain at least one uppercase letter.';
  }

  if (!RegExp(r'[a-z]').hasMatch(password)) {
    return 'Password must contain at least one lowercase letter.';
  }

  if (!RegExp(r'[0-9]').hasMatch(password)) {
    return 'Password must contain at least one number.';
  }

  if (!RegExp(r'[!@#$%^&*(),.?":{}|<>_\-+=/\\[\]`~;]')
      .hasMatch(password)) {
    return 'Password must contain at least one special character.';
  }

  return null;
}


 static String? normalValidator(String? value, String text){
    if(value == null || value.trim().isEmpty){
      return "Please enter your $text";
    }
    return null;
 }

static String? dropdownValidator<T>(
    T? value,
    String fieldName,
    ) {
    if (value == null) {
      return "Please select your $fieldName to continue";
    }
    return null;
}







  // static String? phoneValidator(String? value) {
  //   if (value == null || value.trim().isEmpty) {
  //     return 'Please enter your phone number';
  //   }
  //   final text = value.trim();
  //   final RegExp phoneRegex = RegExp(r'^[279]\d{7}$');
  //   if (!phoneRegex.hasMatch(text)) {
  //     return 'Phone must be 8 digits & start with 2, 7, or 9';
  //   }
  //   return null;
  // }


// static String? phoneValidator(String? value) {
//   if (value == null || value.trim().isEmpty) {
//     return 'Please enter your phone number';
//   }
//   final text = value.trim();
//   // Local Cyprus phone number only (8 digits)
//   final RegExp phoneRegex = RegExp(r'^(?:2\d{7}|9\d{7})$');
//   if (!phoneRegex.hasMatch(text)) {
//     return 'Please enter a valid 8-digit Cyprus phone number';
//   }
//   return null;
// }

static String? phoneValidator(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Please enter your phone number';
  }

  final text = value.trim();

  // Cyprus mobile: 9 + operator digit (4,5,6,7,9) + 6 digits = 8 digits total
  final phoneRegex = RegExp(r'^9[4-79]\d{6}$');

  if (!phoneRegex.hasMatch(text)) {
    return 'Please enter a valid Cyprus mobile number';
  }

  return null;
}





}