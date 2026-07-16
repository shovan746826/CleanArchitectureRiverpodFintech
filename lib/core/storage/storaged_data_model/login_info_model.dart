
/*
class LoginModel {
  final int? userID;
  final String? loginID;
  final String? userName;
  final String? name;
  final String? surName;
  final String? mobileNo;
  final String? sessionId;
  final bool isAuthenicated;
  final int? remitterID;
  final String? clientID;
  final String? birthDate;
  final int? countryID;
  final int? exchangeID;

  LoginModel({
    this.userID,
    this.loginID,
    this.userName,
    this.name,
    this.surName,
    this.sessionId,
    this.mobileNo,
    this.isAuthenicated = false,
    this.remitterID,
    this.clientID,
    this.birthDate,
    this.countryID,
    this.exchangeID,
  });

  // JSON Map থেকে Model অবজেক্ট তৈরি
  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      userID: json['userID'],
      loginID: json['loginID'],
      userName: json['userName'],
      name: json['name'],
      surName: json["surName"],
      mobileNo: json['mobileNo'],
      sessionId: json['sessionId'],
      isAuthenicated: json['isAuthenicated'] ?? false,
      remitterID: json['remitterID'],
      clientID: json['clientID'],
      birthDate: json['birthDate'],
      countryID: json['countryID'],
      exchangeID: json["exchangeID"],
    );
  }

  // Model থেকে আবার Map এ রূপান্তর (সেভ করার জন্য)
  Map<String, dynamic> toJson() {
    return {
      'userID': userID,
      'loginID': loginID,
      'userName': userName,
      'name': name,
      "surName": surName,
      'sessionId': sessionId,
      'isAuthenicated': isAuthenicated,
      'remitterID': remitterID,
      'clientID': clientID,
      "exchangeID" : exchangeID,
    };
  }
}
*/

class LoginModel {
  final int? userID;
  final int? userType;
  final String? loginID;
  final String? email;
  final String? mobileNo;
  final String? userName;
  final String? name;
  final String? surName;
  final String? birthDate;
  final String? sessionId;
  final bool isAuthenicated;
  final int? remitterID;
  final String? clientID;
  final int? countryID;
  final int? exchangeID;

  const LoginModel({
    this.userID,
    this.userType,
    this.loginID,
    this.email,
    this.mobileNo,
    this.userName,
    this.name,
    this.surName,
    this.birthDate,
    this.sessionId,
    this.isAuthenicated = false,
    this.remitterID,
    this.clientID,
    this.countryID,
    this.exchangeID,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    
    return LoginModel(
      userID: json['userID'] as int?,
      userType: json['userType'] as int?,
      loginID: json['loginID']?.toString(),
      email: json['email']?.toString(),
      mobileNo: json['mobileNo']?.toString(),
      userName: json['userName']?.toString(),
      name: json['name']?.toString(),
      surName: json['surName']?.toString(),
      birthDate: json['birthDate']?.toString(),
      sessionId: json['sessionId']?.toString(),
      isAuthenicated: json['isAuthenicated'] == true,
      remitterID: json['remitterID'] as int?,
      clientID: json['clientID']?.toString(),
      countryID: json['countryID'] as int?,
      exchangeID: json['exchangeID'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userID': userID,
      'userType': userType,
      'loginID': loginID,
      'email': email,
      'mobileNo': mobileNo,
      'userName': userName,
      'name': name,
      'surName': surName,
      'birthDate': birthDate,
      'sessionId': sessionId,
      'isAuthenicated': isAuthenicated,
      'remitterID': remitterID,
      'clientID': clientID,
      'countryID': countryID,
      'exchangeID': exchangeID,
    };
  }
}



///[userLogincredentials]

class UserLoginCredentials  {
  final String? loginID;
  final String? password;


  UserLoginCredentials({this.loginID, this.password});

  factory UserLoginCredentials.fromJson(Map<String, dynamic> json) {
    return UserLoginCredentials(
       loginID: json["loginID"],
       password: json["password"]
    );
  }
}


class ForgotPasswordTrams  {
  final String? loginID;
  final String? password;
  final bool? changePassword;


  ForgotPasswordTrams({this.loginID, this.password, this.changePassword = false});

  factory ForgotPasswordTrams.fromJson(Map<String, dynamic> json) {
    return ForgotPasswordTrams(
       loginID: json["loginID"],
       password: json["password"],
       changePassword: json["changePassword"],
    );
  }
}