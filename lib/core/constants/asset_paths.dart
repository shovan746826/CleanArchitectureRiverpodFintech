/// Asset paths used throughout the application
class AssetPaths {
  AssetPaths._();
  //assets/images/banner/banner-1.svg
  // Base paths
  static const String imagesBase = 'assets/images';
  static const String iconsBase = 'assets/icons';
  static const String onboardingBase = '$imagesBase/onboarding';
  static const String socialMediaBase = '$imagesBase/social_media';

  static const String bannerbase = "$imagesBase/banner";


  // Default/placeholder images
  static const String defaultFlag = '$imagesBase/default_flag.svg';
  static const String personalAccountImage = '$imagesBase/personal_account_image.svg';
  static const String rewardImage = '$imagesBase/reward.svg';
  static const String rewardBgImage = '$imagesBase/reward_bg.svg';

  // Onboarding images
  static const String onboard1 = '$onboardingBase/onboard_1.svg';
  static const String biometric = '$onboardingBase/biometric.svg';
  static const String onboard2 = '$onboardingBase/onboard_2.svg';
  static const String onboard3 = '$onboardingBase/onboard_3.svg';
  static const String onboard4 = '$onboardingBase/onboard_4.svg';

  // Banner images 
  static const String banner1 = '$bannerbase/banner_1.svg';
  static const String banner2 = '$bannerbase/banner_2.png';

  // Icons
  static const String personIcon = '$iconsBase/person_icon.svg';
  static const String avatarIcon = '$iconsBase/avatar_icon.svg';
  static const String successIcon = '$iconsBase/success_icon.svg';
  static const String successSecurityIcon = '$iconsBase/success_icon.svg';
  static const String myBalanceIcon = '$iconsBase/mybalance_icon.svg';
  static const String payByBankIcon = '$iconsBase/paybybank_icon.svg';
  static const String cardIcon = '$iconsBase/card_icon.svg';
  static const String bankIcon = '$iconsBase/bank_icon.svg';
  static const String instantBankIcon = '$iconsBase/instant_bank_icon.svg';
  static const String relationIcon = '$iconsBase/relation_icon.svg';
  static const String convert50CurrencyIcon = '$iconsBase/convert50currency_icon.svg';
  static const String getMoneyAbroadIcon = '$iconsBase/getmoneyabroad_icon.svg';
  static const String respondRequestMoneyIcon = '$iconsBase/respond_request_money.svg';
  static const String editIcon = "$iconsBase/edit_icon.svg";
  static const String walletAccount = "$iconsBase/wallet_account.svg";

  // Transfer type - first UI (SEPA, Nec Pay, International)
  static const String sepaLogo = '$imagesBase/logos/sepa.svg';
  static const String necPayLogo = '$imagesBase/logos/nec_pay.svg';
  static const String otherBanksIcon = '$iconsBase/other_banks.svg';
  static const String earnReturnIcon = '$iconsBase/earn_return.svg';
  static const String autoConversionIcon = '$iconsBase/auto_conversion.svg';

  // Transfer type - international options (Bank, Mobile Wallet, Cash Payee)
  static const String bankIcon2 = '$iconsBase/bank_icon_2.svg';
  /// Same asset as [payByBankIcon] (single SVG for both flows).
  static const String mobileWalletIcon = payByBankIcon;
  static const String cashIcon = '$iconsBase/cash.svg';
  static const String cashPayeeIcon = '$iconsBase/cash_payee_icon.svg';
  static const String searchIcon = '$iconsBase/search.svg';
  static const String incompleteProfileIcon = '$iconsBase/incomplete_profile.svg';
  static const String appleIcon = '$iconsBase/apple_icon.svg';
  static const String googleIcon = '$iconsBase/google_icon.svg';

  // More screen icons
  static const String moreScreenIconsBase = '$iconsBase/more_screen_icons';
  static const String myRewardsIcon = '$moreScreenIconsBase/my_rewards.svg';
  static const String logOutIcon = '$moreScreenIconsBase/log_out.svg';
  static const String settingICon = '$moreScreenIconsBase/settings-svgrepo-com.svg';
  static const String termsConditionIcon = '$moreScreenIconsBase/terms_condition.svg';
  static const String trackTransactionIcon = '$moreScreenIconsBase/track_transaction.svg';
  static const String transactionHistoryIcon = '$moreScreenIconsBase/transaction_history.svg';
  static const String ratingIcon = '$moreScreenIconsBase/rating.svg';
  static const String contactUsIcon = '$moreScreenIconsBase/contact_us.svg';
  static const String ttCorrectionIcon = '$moreScreenIconsBase/tt_correction.svg';
  static const String aboutUsIcon = '$moreScreenIconsBase/about_us.svg';
  static const String feedbackIcon = '$moreScreenIconsBase/feedback.svg';
  static const String uploadDocIcon = '$moreScreenIconsBase/upload_doc.svg';
  static const String ttCancelIcon = '$moreScreenIconsBase/tt_cancel.svg';
  static const String shareLinkIcon = '$moreScreenIconsBase/share_link.svg';
  static const String receiversIcon = '$moreScreenIconsBase/receivers.svg';
  static const String personalInfoIcon = '$moreScreenIconsBase/personal_info.svg';
  static const String privacyPolicyIcon = '$moreScreenIconsBase/privacy_policy.svg';
  static const String inviteFriendIcon = '$moreScreenIconsBase/invite_friend.svg';
  static const String updateNowIcon = '$moreScreenIconsBase/update_now.svg';
  static const String showDocIcon = '$moreScreenIconsBase/show_doc.svg';
  static const String changePassIcon = '$moreScreenIconsBase/change_pass.svg';
  static const String requestSendResponseIcon = '$moreScreenIconsBase/request_send_response.svg';
  static const String copyIcon = '$iconsBase/copy.svg';
  static const String idCard = '$iconsBase/id_card.svg';

  // Logos (payment method confirmation dialogs)
  static const String logosBase = '$imagesBase/logos';
  static const String bankLogoBase = '$logosBase/bank_logo';
  static const String currencyFlagsBase = '$logosBase/currency_flags';
  static const String visaMasterLogo = '$logosBase/visamaster_logo.svg';

  // Currency flags
  static const String usdFlag = '$currencyFlagsBase/USD.svg';
  static const String gbpFlag = '$currencyFlagsBase/GBP.svg';
  static const String eurFlag = '$currencyFlagsBase/EUR.svg';
  static const String eurBg = '$currencyFlagsBase/EUR_bg.svg';
  static const String cadBg = '$currencyFlagsBase/CAD_bg.png';
  static const String cadFlag = '$currencyFlagsBase/CAD.svg';
  static const String aedFlag = '$currencyFlagsBase/AED.svg';
  static const String audFlag = '$currencyFlagsBase/AUD.svg';
  static const String chfFlag = '$currencyFlagsBase/CHF.svg';

  // Mobile wallet logos
  static const String bkashLogo = '$logosBase/bkash.svg';
  static const String rocketLogo = '$logosBase/rocket.svg';
  static const String nagadLogo = '$logosBase/nagad.svg';

  // Nav bar icons
  static const String navHomeIcon = '$iconsBase/Home_nav_icon.svg';
  static const String navAccountIcon = '$iconsBase/account_nav_icon.svg';
  static const String navCardIcon = '$iconsBase/card_icon.svg';
  static const String sendIcon = '$iconsBase/send_icon.svg';
  static const String sendLineIcon = '$iconsBase/send.svg';

  // Profile / settings icons (add dedicated files to assets/icons/ when available)
  static const String settingIcon = '$iconsBase/person_icon.svg';
  static const String customerServiceIcon = '$iconsBase/person_icon.svg';
  static const String logoutIcon = '$iconsBase/person_icon.svg';
  static const String navScanIcon = '$iconsBase/person_icon.svg';
  static const String navSearchIcon = '$iconsBase/person_icon.svg';
  static const String navInboxIcon = '$iconsBase/person_icon.svg';
  static const String notificationIcon = '$iconsBase/notification_bell.svg';
  static const String continueClickIcon = '$iconsBase/continue_click_icon.svg';

  // Social media icons
  static const String facebookIcon = '$socialMediaBase/facebook.svg';
  static const String instagramIcon = '$socialMediaBase/insta.svg';
  static const String linkedinIcon = '$socialMediaBase/linkdn.svg';
  static const String telegramIcon = '$socialMediaBase/telegram.svg';
  static const String tiktokIcon = '$socialMediaBase/tiktok.svg';
  static const String twitterXIcon = '$socialMediaBase/twitter_x.svg';
  static const String whatsappIcon = '$socialMediaBase/whatsapp.svg';
  static const String inviteFriendCardImage = '$socialMediaBase/invite_friend_card.svg';

  // Onboarding images list
  static const List<String> onboardingImages = [
    onboard1,
    onboard2,
    onboard3,
    onboard4,
  ];
}
