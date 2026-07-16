// class SecureStorage {

// }

import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SecureStorageService {

  SecureStorageService._();
  static final SecureStorageService instance = SecureStorageService._();

  final _storage = const FlutterSecureStorage(
    // ignore: deprecated_member_use
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock_this_device),
  );
   

  Future<void> write(String key, String value) async {
    await _storage.write(key: key, value: value);
  }


  Future<String?> read(String key) async {
    return await _storage.read(key: key);
  }


  Future<void> writeModel(String key, Map<String, dynamic> model) async {
    String jsonString = jsonEncode(model);
    await _storage.write(key: key, value: jsonString);
  }


  Future<Map<String, dynamic>?> readModel(String key) async {
    String? jsonString = await _storage.read(key: key);
    if (jsonString != null) {
      return jsonDecode(jsonString) as Map<String, dynamic>;
    }
    return null;
  }


  Future<void> delete(String key) async {
    await _storage.delete(key: key);
  }


  Future<void> clearAll() async {
    await _storage.deleteAll();
  }

}


final secureStorageProvider = Provider<SecureStorageService>((ref) {
  return SecureStorageService.instance;
});