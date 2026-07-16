class TokenManager {
  TokenManager._();

  static final TokenManager instance = TokenManager._();

  String? remittanceToken;

  String? walletAccessToken;
  String? walletRefreshToken;

  void setRemittanceToken(String? token) {
    remittanceToken = token;
  }

  void setWalletToken({
    required String? accessToken,
    required String? refreshToken,
  }) {
    walletAccessToken = accessToken;
    walletRefreshToken = refreshToken;
  }

  void clearWalletToken() {
    walletAccessToken = null;
    walletRefreshToken = null;
  }
}


/*

await ref.read(secureStorageProvider).writeModel(
  StorageKey.walletLoginInfo,
  response,
);

TokenManager.instance.setWalletToken(
  accessToken: response["payload"]["access_token"],
  refreshToken: response["payload"]["refresh_token"],
);


 */