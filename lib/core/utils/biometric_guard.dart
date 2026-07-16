// // import 'package:flutter/material.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';

// // import 'biometric_auth_service.dart';

// // final sendNowBiometricGuardProvider = Provider<SendNowBiometricGuard>((ref) {
// //   return SendNowBiometricGuard(ref);
// // });

// // class SendNowBiometricGuard {
// //   final Ref ref;

// //   SendNowBiometricGuard(this.ref);

// //   Future<bool> verifyForSendNow(
// //     BuildContext context, {
// //     String reason = 'Verify account owner to send money',
// //   }) async {
// //     final biometricService = ref.read(biometricAuthServiceProvider);

// //     final available = await biometricService.isBiometricAvailable();

// //     if (!context.mounted) return false;

// //     if (!available) {
// //       _showMessage(
// //         context,
// //         'Please enable Fingerprint / Face ID from your device settings',
// //       );
// //       return false;
// //     }

// //     final authenticated = await biometricService.authenticate(
// //       reason: reason,
// //     );

// //     if (!context.mounted) return false;

// //     if (!authenticated) {
// //       _showMessage(
// //         context,
// //         'Account owner verification failed',
// //       );
// //       return false;
// //     }

// //     return true;
// //   }

// //   void _showMessage(BuildContext context, String message) {
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(
// //         content: Text(message),
// //       ),
// //     );
// //   }
// // }


// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import 'biometric_auth_service.dart';

// final sendNowBiometricGuardProvider =
//     Provider<SendNowBiometricGuard>((ref) {
//   return SendNowBiometricGuard(ref);
// });

// class SendNowBiometricGuard {
//   final Ref ref;

//   SendNowBiometricGuard(this.ref);

//   Future<bool> verifyForSendNow(
//     BuildContext context, {
//     String? reason,
//   }) async {
//     final authService = ref.read(
//       biometricAuthServiceProvider,
//     );

//     /*
//      * Authentication dialog দেখানোর আগে device check।
//      */
//     final deviceInfo = await authService.getDeviceAuthInfo();

//     if (!context.mounted) return false;

//     final methodName = deviceInfo.methodName;

//     if (!deviceInfo.isSupported) {
//       _showMessage(
//         context,
//         '$methodName is not supported on this device',
//       );

//       return false;
//     }

//     if (!deviceInfo.hasEnrolledMethod) {
//       _showMessage(
//         context,
//         'Please set up $methodName from your device settings first',
//       );

//       return false;
//     }

//     final result = await authService.authenticate(
//       reason: reason ??
//           'Verify account owner with $methodName to send money',
//     );

//     if (!context.mounted) return false;

//     switch (result.status) {
//       case DeviceAuthAttemptStatus.success:
//         return true;

//       case DeviceAuthAttemptStatus.notSupported:
//         _showMessage(
//           context,
//           '$methodName is not supported on this device',
//         );
//         return false;

//       case DeviceAuthAttemptStatus.notEnrolled:
//         _showMessage(
//           context,
//           'Please set up $methodName from your device settings first',
//         );
//         return false;

//       case DeviceAuthAttemptStatus.cancelled:
//         _showMessage(
//           context,
//           '$methodName verification was cancelled',
//         );
//         return false;

//       case DeviceAuthAttemptStatus.lockedOut:
//         _showMessage(
//           context,
//           '$methodName is locked. Unlock your device with PIN or password, then try again.',
//         );
//         return false;

//       case DeviceAuthAttemptStatus.temporarilyUnavailable:
//         _showMessage(
//           context,
//           '$methodName is temporarily unavailable. Please try again.',
//         );
//         return false;

//       case DeviceAuthAttemptStatus.alreadyInProgress:
//         _showMessage(
//           context,
//           '$methodName verification is already running',
//         );
//         return false;

//       case DeviceAuthAttemptStatus.failed:
//         _showMessage(
//           context,
//           '$methodName verification failed',
//         );
//         return false;

//       case DeviceAuthAttemptStatus.error:
//         _showMessage(
//           context,
//           'Unable to verify with $methodName',
//         );
//         return false;
//     }
//   }

//   void _showMessage(
//     BuildContext context,
//     String message,
//   ) {
//     final messenger = ScaffoldMessenger.of(context);

//     messenger
//       ..hideCurrentSnackBar()
//       ..showSnackBar(
//         SnackBar(
//           content: Text(message),
//           behavior: SnackBarBehavior.floating,
//         ),
//       );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/utils/wallet_biometric_settings_controller.dart' show biometricSettingProvider;

import 'biometric_auth_service.dart';

final sendNowBiometricGuardProvider =
    Provider<SendNowBiometricGuard>((ref) {
  return SendNowBiometricGuard(ref);
});

class SendNowBiometricGuard {
  final Ref ref;

  SendNowBiometricGuard(this.ref);

  Future<bool> verifyForSendNow(
    BuildContext context, {
    String? reason,
  }) async {
    try {
      /*
       * Latest device status এবং saved switch value load করবে।
       */
      ref.invalidate(biometricSettingProvider);

      final setting = await ref.read(
        biometricSettingProvider.future,
      );

      if (!context.mounted) return false;

      final deviceInfo = setting.deviceInfo;
      final methodName = deviceInfo.methodName;

      /*
       * Device supported নয়।
       */
      if (!deviceInfo.isSupported) {
        _showMessage(
          context,
          '$methodName is not supported on this device',
        );

        return false;
      }

      /*
       * Fingerprint / Face ID device settings-এ setup নেই।
       */
      if (!deviceInfo.hasEnrolledMethod) {
        _showMessage(
          context,
          'Please set up $methodName from your device settings first',
        );

        return false;
      }

      /*
       * User app settings থেকে switch OFF করেছেন।
       */
      if (!setting.isEnabled) {
        _showMessage(
          context,
          '$methodName verification is disabled from app settings',
        );

        return false;
      }

      final authService = ref.read(
        biometricAuthServiceProvider,
      );

      final result = await authService.authenticate(
        reason: reason ??
            'Verify your identity with $methodName to continue',
      );

      if (!context.mounted) return false;

      if (result.isSuccess) {
        return true;
      }

      _handleFailedResult(
        context: context,
        result: result,
      );

      return false;
    } catch (_) {
      if (context.mounted) {
        _showMessage(
          context,
          'Unable to complete verification',
        );
      }

      return false;
    }
  }

  void _handleFailedResult({
    required BuildContext context,
    required DeviceAuthResult result,
  }) {
    final methodName = result.deviceInfo.methodName;

    switch (result.status) {
      case DeviceAuthStatus.cancelled:
        _showMessage(
          context,
          '$methodName verification was cancelled',
        );
        break;

      case DeviceAuthStatus.notSupported:
        _showMessage(
          context,
          '$methodName is not supported on this device',
        );
        break;

      case DeviceAuthStatus.notEnrolled:
        _showMessage(
          context,
          'Please set up $methodName from your device settings first',
        );
        break;

      case DeviceAuthStatus.lockedOut:
        _showMessage(
          context,
          '$methodName is locked. Unlock your device and try again.',
        );
        break;

      case DeviceAuthStatus.temporarilyUnavailable:
        _showMessage(
          context,
          '$methodName is temporarily unavailable',
        );
        break;

      case DeviceAuthStatus.alreadyInProgress:
        _showMessage(
          context,
          '$methodName verification is already running',
        );
        break;

      case DeviceAuthStatus.failed:
        _showMessage(
          context,
          '$methodName verification failed',
        );
        break;

      case DeviceAuthStatus.error:
        _showMessage(
          context,
          'Unable to verify with $methodName',
        );
        break;

      case DeviceAuthStatus.success:
        break;
    }
  }

  void _showMessage(
    BuildContext context,
    String message,
  ) {
    final messenger = ScaffoldMessenger.of(context);

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }
}