
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/storage/storaged_data_model/login_info_model.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/storage/storaged_data_model/payment_remi_info.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/storage/storage_core/secure_storage.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/storage/storage_core/storage_key.dart';
// final loginInfoProvider = FutureProvider<LoginModel?>((ref) async {
//   final storage = ref.watch(secureStorageProvider);
//   final Map<String, dynamic>? data = await storage.readModel(StorageKey.loginInfo);
  
//   if (data != null) {
//     return LoginModel.fromJson(data);
//   }
//   return null;
// });

final loginInfoProvider = FutureProvider<LoginModel?>((ref) async {
  final storage = ref.watch(secureStorageProvider);
  final data = await storage.readModel(StorageKey.loginInfo); // Debug print to check the data
  if (data != null) {
    return LoginModel.fromJson(data);
  }
  return null;
});


//StorageKey.remitterPaymentInfo 
final remitterPaymentInfoLocalData = FutureProvider<RemitterPaymentInfo?>((ref) async { 
  final storage = ref.watch(secureStorageProvider);
  final Map<String, dynamic>? data = await storage.readModel(StorageKey.remitterPaymentInfo);
  if (data != null) {
    return RemitterPaymentInfo.fromJson(data);
  }
  return null;
});



final userLoginCredentialsprovider = FutureProvider<UserLoginCredentials?>((ref) async{
  final storage = ref.watch(secureStorageProvider);
  final Map<String, dynamic>? data = await storage.readModel(StorageKey.userLogincredentials);
  if (data != null) {
    return UserLoginCredentials.fromJson(data);
  }
  return null;
});


final promoCodeProviderLocal = FutureProvider<String>((ref) async{
  final storage = ref.watch(secureStorageProvider);
  final  data = await storage.read(StorageKey.promoCode);
  if (data != null) {
    return data;
  }
  return "";
});

final sequrityPinLocal = FutureProvider<String>((ref) async{
  final storage = ref.watch(secureStorageProvider);
  final  data = await storage.read(StorageKey.securityPin);
  if (data != null) {
    return data;
  }
  return "";
});



