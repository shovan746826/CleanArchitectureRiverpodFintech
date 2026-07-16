// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package:local_auth/local_auth.dart';

// // final biometricAuthServiceProvider = Provider<BiometricAuthService>((ref) {
// //   return BiometricAuthService();
// // });

// // class BiometricAuthService {
// //   final LocalAuthentication _auth = LocalAuthentication();

// //   Future<bool> isBiometricAvailable() async {
// //     try {
// //       final isDeviceSupported = await _auth.isDeviceSupported();
// //       final canCheckBiometrics = await _auth.canCheckBiometrics;
// //       final availableBiometrics = await _auth.getAvailableBiometrics();

// //       return isDeviceSupported &&
// //           canCheckBiometrics &&
// //           availableBiometrics.isNotEmpty;
// //     } catch (_) {
// //       return false;
// //     }
// //   }

// //   Future<bool> authenticate({
// //     required String reason,
// //   }) async {
// //     try {
// //       final available = await isBiometricAvailable();

// //       if (!available) return false;

// //       return await _auth.authenticate(
// //         localizedReason: reason,
// //         biometricOnly: true,
// //         persistAcrossBackgrounding: true,
// //       );
// //     } catch (_) {
// //       return false;
// //     }
// //   }
// // }



// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:local_auth/local_auth.dart';

// final biometricAuthServiceProvider = Provider<BiometricAuthService>((ref) {
//   return BiometricAuthService();
// });

// /// User-facing text-এ "Biometric" ব্যবহার করা হবে না।
// enum DeviceAuthMethod {
//   face,
//   fingerprint,
//   faceOrFingerprint,
//   unavailable,
// }

// extension DeviceAuthMethodExtension on DeviceAuthMethod {
//   String get displayName {
//     switch (this) {
//       case DeviceAuthMethod.face:
//         return 'Face ID';

//       case DeviceAuthMethod.fingerprint:
//         return 'Fingerprint';

//       case DeviceAuthMethod.faceOrFingerprint:
//         return 'Face ID / Fingerprint';

//       case DeviceAuthMethod.unavailable:
//         return 'Face ID / Fingerprint';
//     }
//   }
// }

// class DeviceAuthInfo {
//   final bool isDeviceSupported;
//   final bool canCheckBiometrics;
//   final List<BiometricType> enrolledTypes;
//   final DeviceAuthMethod method;

//   const DeviceAuthInfo({
//     required this.isDeviceSupported,
//     required this.canCheckBiometrics,
//     required this.enrolledTypes,
//     required this.method,
//   });

//   const DeviceAuthInfo.unavailable()
//       : isDeviceSupported = false,
//         canCheckBiometrics = false,
//         enrolledTypes = const [],
//         method = DeviceAuthMethod.unavailable;

//   /// Device hardware Face/Fingerprint verification support করে কিনা।
//   bool get isSupported {
//     return isDeviceSupported && canCheckBiometrics;
//   }

//   /// User device settings থেকে Face/Fingerprint setup করেছেন কিনা।
//   bool get hasEnrolledMethod {
//     return enrolledTypes.isNotEmpty;
//   }

//   /// Authentication করার জন্য সব requirement ready কিনা।
//   bool get isReady {
//     return isSupported && hasEnrolledMethod;
//   }

//   String get methodName => method.displayName;
// }

// enum DeviceAuthAttemptStatus {
//   success,
//   failed,
//   cancelled,
//   notSupported,
//   notEnrolled,
//   lockedOut,
//   temporarilyUnavailable,
//   alreadyInProgress,
//   error,
// }

// class DeviceAuthAttempt {
//   final DeviceAuthAttemptStatus status;
//   final DeviceAuthInfo info;

//   const DeviceAuthAttempt({
//     required this.status,
//     required this.info,
//   });

//   bool get isSuccess => status == DeviceAuthAttemptStatus.success;
// }

// class BiometricAuthService {
//   final LocalAuthentication _auth = LocalAuthentication();

//   /// Device support, enrolled method এবং Face/Fingerprint type detect করবে।
//   Future<DeviceAuthInfo> getDeviceAuthInfo() async {
//     try {
//       final isDeviceSupported = await _auth.isDeviceSupported();
//       final canCheckBiometrics = await _auth.canCheckBiometrics;

//       List<BiometricType> enrolledTypes = const [];

//       if (canCheckBiometrics) {
//         enrolledTypes = await _auth.getAvailableBiometrics();
//       }

//       final method = _resolveMethod(
//         enrolledTypes: enrolledTypes,
//         canCheckBiometrics: canCheckBiometrics,
//       );

//       return DeviceAuthInfo(
//         isDeviceSupported: isDeviceSupported,
//         canCheckBiometrics: canCheckBiometrics,
//         enrolledTypes: enrolledTypes,
//         method: method,
//       );
//     } catch (_) {
//       return const DeviceAuthInfo.unavailable();
//     }
//   }

//   DeviceAuthMethod _resolveMethod({
//     required List<BiometricType> enrolledTypes,
//     required bool canCheckBiometrics,
//   }) {
//     final hasFace = enrolledTypes.contains(BiometricType.face);

//     final hasFingerprint =
//         enrolledTypes.contains(BiometricType.fingerprint);

//     if (hasFace && hasFingerprint) {
//       return DeviceAuthMethod.faceOrFingerprint;
//     }

//     if (hasFace) {
//       return DeviceAuthMethod.face;
//     }

//     if (hasFingerprint) {
//       return DeviceAuthMethod.fingerprint;
//     }

//     /*
//      * কিছু Android device exact Face/Fingerprint না দিয়ে
//      * BiometricType.strong অথবা BiometricType.weak return করে।
//      */
//     final hasStrongOrWeak =
//         enrolledTypes.contains(BiometricType.strong) ||
//         enrolledTypes.contains(BiometricType.weak);

//     if (hasStrongOrWeak || canCheckBiometrics) {
//       return DeviceAuthMethod.faceOrFingerprint;
//     }

//     return DeviceAuthMethod.unavailable;
//   }

//   Future<DeviceAuthAttempt> authenticate({
//     required String reason,
//   }) async {
//     final info = await getDeviceAuthInfo();

//     if (!info.isSupported) {
//       return DeviceAuthAttempt(
//         status: DeviceAuthAttemptStatus.notSupported,
//         info: info,
//       );
//     }

//     if (!info.hasEnrolledMethod) {
//       return DeviceAuthAttempt(
//         status: DeviceAuthAttemptStatus.notEnrolled,
//         info: info,
//       );
//     }

//     try {
//       final authenticated = await _auth.authenticate(
//         localizedReason: reason,
//         biometricOnly: true,
//         persistAcrossBackgrounding: true,
//       );

//       return DeviceAuthAttempt(
//         status: authenticated
//             ? DeviceAuthAttemptStatus.success
//             : DeviceAuthAttemptStatus.failed,
//         info: info,
//       );
//     } on LocalAuthException catch (error) {
//       return DeviceAuthAttempt(
//         status: _mapExceptionCode(error.code),
//         info: info,
//       );
//     } catch (_) {
//       return DeviceAuthAttempt(
//         status: DeviceAuthAttemptStatus.error,
//         info: info,
//       );
//     }
//   }

//   DeviceAuthAttemptStatus _mapExceptionCode(
//     LocalAuthExceptionCode code,
//   ) {
//     if (code == LocalAuthExceptionCode.userCanceled ||
//         code == LocalAuthExceptionCode.systemCanceled ||
//         code == LocalAuthExceptionCode.timeout ||
//         code == LocalAuthExceptionCode.userRequestedFallback) {
//       return DeviceAuthAttemptStatus.cancelled;
//     }

//     if (code == LocalAuthExceptionCode.noBiometricHardware) {
//       return DeviceAuthAttemptStatus.notSupported;
//     }

//     if (code == LocalAuthExceptionCode.noBiometricsEnrolled ||
//         code == LocalAuthExceptionCode.noCredentialsSet) {
//       return DeviceAuthAttemptStatus.notEnrolled;
//     }

//     if (code == LocalAuthExceptionCode.temporaryLockout ||
//         code == LocalAuthExceptionCode.biometricLockout) {
//       return DeviceAuthAttemptStatus.lockedOut;
//     }

//     if (code ==
//         LocalAuthExceptionCode.biometricHardwareTemporarilyUnavailable) {
//       return DeviceAuthAttemptStatus.temporarilyUnavailable;
//     }

//     if (code == LocalAuthExceptionCode.authInProgress) {
//       return DeviceAuthAttemptStatus.alreadyInProgress;
//     }

//     return DeviceAuthAttemptStatus.error;
//   }
// }


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';

final biometricAuthServiceProvider = Provider<BiometricAuthService>((ref) {
  return BiometricAuthService();
});

enum DeviceAuthMethod {
  face,
  fingerprint,
  faceOrFingerprint,
  unavailable,
}

extension DeviceAuthMethodExtension on DeviceAuthMethod {
  String get displayName {
    switch (this) {
      case DeviceAuthMethod.face:
        return 'Face ID';

      case DeviceAuthMethod.fingerprint:
        return 'Fingerprint';

      case DeviceAuthMethod.faceOrFingerprint:
        return 'Face ID / Fingerprint';

      case DeviceAuthMethod.unavailable:
        return 'Face ID / Fingerprint';
    }
  }
}

class DeviceAuthInfo {
  final bool isDeviceSupported;
  final bool canCheckBiometrics;
  final List<BiometricType> enrolledTypes;
  final DeviceAuthMethod method;

  const DeviceAuthInfo({
    required this.isDeviceSupported,
    required this.canCheckBiometrics,
    required this.enrolledTypes,
    required this.method,
  });

  const DeviceAuthInfo.unavailable()
      : isDeviceSupported = false,
        canCheckBiometrics = false,
        enrolledTypes = const [],
        method = DeviceAuthMethod.unavailable;

  bool get isSupported => canCheckBiometrics;

  bool get hasEnrolledMethod => enrolledTypes.isNotEmpty;

  bool get isReady => isSupported && hasEnrolledMethod;

  String get methodName => method.displayName;
}

enum DeviceAuthStatus {
  success,
  failed,
  cancelled,
  notSupported,
  notEnrolled,
  lockedOut,
  temporarilyUnavailable,
  alreadyInProgress,
  error,
}

class DeviceAuthResult {
  final DeviceAuthStatus status;
  final DeviceAuthInfo deviceInfo;

  const DeviceAuthResult({
    required this.status,
    required this.deviceInfo,
  });

  bool get isSuccess => status == DeviceAuthStatus.success;
}

class BiometricAuthService {
  final LocalAuthentication _localAuth = LocalAuthentication();

  Future<DeviceAuthInfo> getDeviceAuthInfo() async {
    try {
      final isDeviceSupported =
          await _localAuth.isDeviceSupported();

      final canCheckBiometrics =
          await _localAuth.canCheckBiometrics;

      List<BiometricType> enrolledTypes = const [];

      if (canCheckBiometrics) {
        enrolledTypes =
            await _localAuth.getAvailableBiometrics();
      }

      return DeviceAuthInfo(
        isDeviceSupported: isDeviceSupported,
        canCheckBiometrics: canCheckBiometrics,
        enrolledTypes: enrolledTypes,
        method: _resolveAuthMethod(
          enrolledTypes: enrolledTypes,
          canCheckBiometrics: canCheckBiometrics,
        ),
      );
    } catch (_) {
      return const DeviceAuthInfo.unavailable();
    }
  }

  Future<DeviceAuthResult> authenticate({
    required String reason,
  }) async {
    final deviceInfo = await getDeviceAuthInfo();

    if (!deviceInfo.isSupported) {
      return DeviceAuthResult(
        status: DeviceAuthStatus.notSupported,
        deviceInfo: deviceInfo,
      );
    }

    if (!deviceInfo.hasEnrolledMethod) {
      return DeviceAuthResult(
        status: DeviceAuthStatus.notEnrolled,
        deviceInfo: deviceInfo,
      );
    }

    try {
      final authenticated = await _localAuth.authenticate(
        localizedReason: reason,
        biometricOnly: true,
        persistAcrossBackgrounding: true,
      );

      return DeviceAuthResult(
        status: authenticated
            ? DeviceAuthStatus.success
            : DeviceAuthStatus.failed,
        deviceInfo: deviceInfo,
      );
    } on LocalAuthException catch (error) {
      return DeviceAuthResult(
        status: _mapException(error.code),
        deviceInfo: deviceInfo,
      );
    } catch (_) {
      return DeviceAuthResult(
        status: DeviceAuthStatus.error,
        deviceInfo: deviceInfo,
      );
    }
  }

  DeviceAuthMethod _resolveAuthMethod({
    required List<BiometricType> enrolledTypes,
    required bool canCheckBiometrics,
  }) {
    final hasFace =
        enrolledTypes.contains(BiometricType.face);

    final hasFingerprint =
        enrolledTypes.contains(BiometricType.fingerprint);

    if (hasFace && hasFingerprint) {
      return DeviceAuthMethod.faceOrFingerprint;
    }

    if (hasFace) {
      return DeviceAuthMethod.face;
    }

    if (hasFingerprint) {
      return DeviceAuthMethod.fingerprint;
    }

    final hasGenericBiometric =
        enrolledTypes.contains(BiometricType.strong) ||
        enrolledTypes.contains(BiometricType.weak);

    if (hasGenericBiometric || canCheckBiometrics) {
      return DeviceAuthMethod.faceOrFingerprint;
    }

    return DeviceAuthMethod.unavailable;
  }

  DeviceAuthStatus _mapException(
    LocalAuthExceptionCode code,
  ) {
    if (code == LocalAuthExceptionCode.userCanceled ||
        code == LocalAuthExceptionCode.systemCanceled ||
        code == LocalAuthExceptionCode.timeout ||
        code == LocalAuthExceptionCode.userRequestedFallback) {
      return DeviceAuthStatus.cancelled;
    }

    if (code == LocalAuthExceptionCode.noBiometricHardware) {
      return DeviceAuthStatus.notSupported;
    }

    if (code == LocalAuthExceptionCode.noBiometricsEnrolled ||
        code == LocalAuthExceptionCode.noCredentialsSet) {
      return DeviceAuthStatus.notEnrolled;
    }

    if (code == LocalAuthExceptionCode.temporaryLockout ||
        code == LocalAuthExceptionCode.biometricLockout) {
      return DeviceAuthStatus.lockedOut;
    }

    if (code ==
        LocalAuthExceptionCode
            .biometricHardwareTemporarilyUnavailable) {
      return DeviceAuthStatus.temporarilyUnavailable;
    }

    if (code == LocalAuthExceptionCode.authInProgress) {
      return DeviceAuthStatus.alreadyInProgress;
    }

    return DeviceAuthStatus.error;
  }
}