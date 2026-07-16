//Custom logger for testing 
import 'package:flutter/foundation.dart';
class Logger{
  final String? key;
  final dynamic value;
  Logger({@required this.key, @required this.value}){
    if(kDebugMode){
       print(
        """
        ----------------------------------------------
        " 🌶️ $key : $value"
        ----------------------------------------------
        """);
    }
  }
}