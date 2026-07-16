
// ignore_for_file: prefer_interpolation_to_compose_strings

import 'package:new_clean_architecture_riverpod_fintech/core/constants/app_urls.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/constants/logger.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/network/api_services.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/network/token_manager.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/network/wallet_token_refresher.dart';

import '../storage/storage_core/secure_storage.dart';
import '../storage/storage_core/storage_key.dart';
import '../storage/storaged_data_model/login_info_model.dart';

Future<void> initApp() async {
  final storage = SecureStorageService.instance;

  try {
    final loginData = await storage.readModel(StorageKey.loginInfo);

    if (loginData != null) {
      final model = LoginModel.fromJson(loginData);

      TokenManager.instance.setRemittanceToken(
        model.sessionId,
      );
    }

    final walletData = await storage.readModel(
      StorageKey.walletLoginInfo,
    );

    if (walletData != null && walletData["payload"] != null) {
      final payload = walletData["payload"];

      TokenManager.instance.setWalletToken(
        accessToken: payload["access_token"],
        refreshToken: payload["refresh_token"],
      );
    }
  } catch (e) {
    Logger(
      key: "initApp storage error",
      value: e.toString(),
    );

    TokenManager.instance.setRemittanceToken(null);
    TokenManager.instance.clearWalletToken();
  }

  ApiServices.remittance.init(
    baseUrl: AppUrls.remittanceBaseUrl,
    forceReInit: true,
    allowBadCertificate: true,
    headerBuilder: () => {
      "Content-Type": "application/json",
      "Accept": "application/json",
      if (TokenManager.instance.remittanceToken != null)
        "RequestVerificationToken": TokenManager.instance.remittanceToken!,
    },
  );

  ApiServices.wallet.init(
    baseUrl: AppUrls.walletBaseUrl,
    forceReInit: true,
    allowBadCertificate: true,
    headerBuilder: () => {
      "Content-Type": "application/json",
      "Accept": "application/json",
      "Module": "TRWAEByZWRsdGQl",
      if (TokenManager.instance.walletAccessToken != null)
        "Authorization": "Bearer ${TokenManager.instance.walletAccessToken}",
    },
    onUnauthorized: () async {
      Logger(
        key: "Wallet onUnauthorized",
        value: "Trying wallet token refresh",
      );

      return await WalletTokenRefresher.refresh();
    },
  );
}