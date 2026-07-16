// ignore_for_file: unnecessary_string_interpolations

import 'dart:io';
import 'package:android_id/android_id.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class DeviceIdService {
  final DeviceInfoPlugin _deviceInfoPlugin = DeviceInfoPlugin();
  final _androidIdPlugin = const AndroidId();
  
  // Secure storage uses iOS Keychain out of the box to survive app uninstallation
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    
  );
  static const _keyIosDeviceId = 'wallet_secure_ios_device_id';

  Future<Map<String, dynamic>> getAuthPayload({required String userId}) async {
    String os = Platform.isAndroid ? "Android" : "IOS";
    String? finalDeviceId;
    String modelName = "Unknown";

    if (Platform.isAndroid) {
      final androidInfo = await _deviceInfoPlugin.androidInfo;
      modelName = "${androidInfo.brand} ${androidInfo.model}";

      // Fetches the official SSAID (Android ID) which persists after uninstallation
      finalDeviceId = await _androidIdPlugin.getId();
      
    } else if (Platform.isIOS) {
      final iosInfo = await _deviceInfoPlugin.iosInfo;
      modelName = iosInfo.name;
      
      // Step 1: Try reading the previously saved ID from iOS Keychain
      finalDeviceId = await _storage.read(key: _keyIosDeviceId);
      
      // Step 2: If not found (first time ever), get IDFV and save it to Keychain
      if (finalDeviceId == null || finalDeviceId.isEmpty) {
        finalDeviceId = iosInfo.identifierForVendor;
        if (finalDeviceId != null) {
          await _storage.write(key: _keyIosDeviceId, value: finalDeviceId);
        }
      }
    }

    return {
      'user_id': userId,
      'os': os,
      'device_id': finalDeviceId ?? '$modelName',
      'model': modelName,
    };
  }
}

///[Work note]
/*


Here is the exact translation of your points into accurate, professional English that you can use for your project documentation or backend team communications:
---
* **Android Persistence:** Even if the app is uninstalled and reinstalled on Android, the `android_id` package will return the exact same ID (unless the device undergoes a factory reset).
* **iOS Persistence via Keychain:** On iOS, even if the app is uninstalled, `flutter_secure_storage` keeps your generated or retrieved ID safely inside the iPhone's Keychain. As a result, the old ID will always be recovered upon reinstallation.
* **Perfect Response Payload:** The method returns the data map strictly structured with the 4 keys (`user_id`, `os`, `device_id`, `model`) precisely matching your architectural requirements.



 */