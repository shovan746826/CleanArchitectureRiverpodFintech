
import 'package:new_clean_architecture_riverpod_fintech/core/constants/app_urls.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/constants/logger.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/enums/enum_data.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/network/api_services.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/network/token_manager.dart';

import '../storage/storage_core/secure_storage.dart';
import '../storage/storage_core/storage_key.dart';
import '../utils/session_manager.dart';

class WalletTokenRefresher {
  static bool _isRefreshing = false;

  static Future<bool> refresh() async {
    if (_isRefreshing) {
      Logger(
        key: "WalletTokenRefresher",
        value: "Already refreshing. Skip duplicate refresh.",
      );
      return false;
    }

    _isRefreshing = true;

    try {
      final refreshToken = TokenManager.instance.walletRefreshToken;

      if (refreshToken == null || refreshToken.isEmpty) {
        Logger(
          key: "WalletTokenRefresher",
          value: "Refresh token is empty.",
        );
        return false;
      }

      final response = await ApiServices.wallet.request(
        AppUrls.walletRefreshToken,
        Method.POST,
        {
          "refresh_token": refreshToken,
        },

        /// Very important:
        /// refresh API jodi 401 dey, abar refresh call korbe na.
        skipAuthRefresh: true,
      );

      Logger(
        key: "Wallet refresh response",
        value: response,
      );

      final payload = response["payload"];

      if (response["issuccess"] == true && payload != null) {
        final newAccessToken = payload["access_token"];
        final newRefreshToken = payload["refresh_token"];

        if (newAccessToken == null || newRefreshToken == null) {
          return false;
        }

        TokenManager.instance.setWalletToken(
          accessToken: newAccessToken,
          refreshToken: newRefreshToken,
        );

        await SecureStorageService.instance.writeModel(
          StorageKey.walletLoginInfo,
          response,
        );

        Logger(
          key: "WalletTokenRefresher",
          value: "Token refresh success.",
        );

        return true;
      }else{
        // AppRouter.router.goNamed(RouteNames.login);
        SessionManager.autoLogOut();
        Logger(
          key: "Wallet refresh response logout responce",
          value: response,
        );
      }

      Logger(
        key: "WalletTokenRefresher",
        value: "Token refresh failed: $response",
      );

      return false;
    } catch (e) {
      Logger(
        key: "WalletTokenRefresher error",
        value: e.toString(),
      );

      return false;
    } finally {
      _isRefreshing = false;
    }
  }
}