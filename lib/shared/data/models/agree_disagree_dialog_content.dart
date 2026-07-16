import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
  import 'package:new_clean_architecture_riverpod_fintech/core/constants/asset_paths.dart';

/// Model for agree/disagree dialog content.
/// Use [byPaymentMode] for payment mode presets or construct with custom data.
class AgreeDisagreeDialogContent {
  final String title;
  final Widget leading;
  final String subtitle;
  final List<String> bullets;
  final String noteTitle;
  final List<String> notes;

  const AgreeDisagreeDialogContent({
    required this.title,
    required this.leading,
    required this.subtitle,
    required this.bullets,
    required this.noteTitle,
    required this.notes,
  });

  /// Returns content for the given payment mode keyword.
  /// API keywords: paybybank, card, googlepay, applepay.
  static AgreeDisagreeDialogContent byPaymentMode(String mode) {
    switch (mode) {
      case 'paybybank':
      case 'pay_by_bank':
        return bankTransfer;
      case 'card':
        return debitCard;
      case 'googlepay':
      case 'google_pay':
        return googlePay;
      case 'applepay':
      case 'apple_pay':
        return applePay;
      default:
        return const AgreeDisagreeDialogContent(
          title: '',
          leading: SizedBox.shrink(),
          subtitle: '',
          bullets: [],
          noteTitle: '',
          notes: [],
        );
    }
  }

  static final AgreeDisagreeDialogContent bankTransfer = AgreeDisagreeDialogContent(
    title: 'Bank Transfer',
    leading: SizedBox(
      width: 48,
      height: 28,
      child: SvgPicture.asset(AssetPaths.bankIcon, fit: BoxFit.contain),
    ),
    subtitle:
        'By Proceeding Further With This Transaction, You Confirm The Followings',
    bullets: [
      'You are using your personal bank account details.',
      'You are not transferring through any Business/Commercial account.',
    ],
    noteTitle: 'Please Note Followings',
    notes: [
      'Nec Pay has a right to cancel your transaction for any reason (i.e., funds are not coming from your account or any other compliance issue).',
    ],
  );

  static final AgreeDisagreeDialogContent debitCard = AgreeDisagreeDialogContent(
    title: 'Debit Card',
    leading: SizedBox(
      width: 48,
      height: 28,
      child: SvgPicture.asset(AssetPaths.visaMasterLogo, fit: BoxFit.contain),
    ),
    subtitle:
        'By Proceeding Further With This Transaction, You Confirm The Followings',
    bullets: [
      'You are using your personal card.',
      'You are not using any Business/Commercial card.',
      'Your detail, i.e., Name and Address are the same with the card issuing bank as you have provided to Nec Pay Limited.',
      'Your card is 3D security enabled.',
    ],
    noteTitle: 'Please Note The Followings',
    notes: [
      'Nec Money Transfer has a right to Cancel your transaction for any reason (i.e., Not fully authenticated transaction or any other compliance issue).',
      'Please use your locally issued card.',
    ],
  );

  static final AgreeDisagreeDialogContent googlePay = AgreeDisagreeDialogContent(
    title: 'Google Pay',
    leading: SizedBox(
      width: 48,
      height: 28,
      child: SvgPicture.asset(AssetPaths.googleIcon, fit: BoxFit.contain),
    ),
    subtitle:
        'By Proceeding Further With This Transaction, You Confirm The Followings',
    bullets: [
      'You are using your personal card via Google Pay.',
      'You are not using any Business/Commercial card.',
      'Your detail, i.e., Name and Address are the same with the card issuing bank as you have provided to Nec Pay Limited.',
      'Your card is 3D security enabled.',
    ],
    noteTitle: 'Please Note The Followings',
    notes: [
      'Nec Money Transfer has a right to Cancel your transaction for any reason (i.e., Not fully authenticated transaction or any other compliance issue).',
      'Please use your locally issued card.',
    ],
  );

  static final AgreeDisagreeDialogContent applePay = AgreeDisagreeDialogContent(
    title: 'Apple Pay',
    leading: SizedBox(
      width: 48,
      height: 28,
      child: SvgPicture.asset(AssetPaths.appleIcon, fit: BoxFit.contain),
    ),
    subtitle:
        'By Proceeding Further With This Transaction, You Confirm The Followings',
    bullets: [
      'You are using your personal card via Apple Pay.',
      'You are not using any Business/Commercial card.',
      'Your detail, i.e., Name and Address are the same with the card issuing bank as you have provided to Nec Pay Limited.',
      'Your card is 3D security enabled.',
    ],
    noteTitle: 'Please Note The Followings',
    notes: [
      'Nec Money Transfer has a right to Cancel your transaction for any reason (i.e., Not fully authenticated transaction or any other compliance issue).',
      'Please use your locally issued card.',
    ],
  );
}
