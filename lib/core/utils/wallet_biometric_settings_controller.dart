// // import 'package:flutter_riverpod/flutter_riverpod.dart';

// // import '../storage/storage_core/read_secure_data.dart';
// // import '../storage/storage_core/secure_storage.dart';
// // import 'biometric_auth_service.dart';

// // enum LoginBiometricResult {
// //   enabled,
// //   disabled,
// //   needFirstLogin,
// //   notAvailable,
// //   authFailed,
// // }

// // final loginBiometricProvider =
// //     AsyncNotifierProvider<LoginBiometricController, bool>(
// //   LoginBiometricController.new,
// // );

// // class LoginBiometricController extends AsyncNotifier<bool> {

// //   String _key(String loginId) => 'login_biometric_enabled_$loginId';

// //   @override
// //   Future<bool> build() async {
// //     final storage = ref.watch(secureStorageProvider);

// //     final loginAsync = await ref.read(userLoginCredentialsprovider.future);

// //     final loginId = loginAsync?.loginID;
// //     final password = loginAsync?.password;

// //     // loginID/password na thakle biometric login off
// //     if (loginId == null ||
// //         loginId.isEmpty ||
// //         password == null ||
// //         password.isEmpty) {
// //       return false;
// //     }

// //     final savedValue = await storage.read(
// //       _key(loginId),
// //     );

// //     // User jodi manually OFF kore, tahole OFF thakbe
// //     if (savedValue == 'false') {
// //       return false;
// //     }

// //     // User manually ON kore thakle ON
// //     if (savedValue == 'true') {
// //       return true;
// //     }

// //     // First time auto ON, because credential already saved ache
// //     return true;
// //   }

// //   Future<LoginBiometricResult> setLoginBiometricEnabled(bool value) async {
// //     final storage = ref.read(secureStorageProvider);

// //     final loginAsync = await ref.read(userLoginCredentialsprovider.future);

// //     final loginId = loginAsync?.loginID;
// //     final password = loginAsync?.password;

// //     if (loginId == null ||
// //         loginId.isEmpty ||
// //         password == null ||
// //         password.isEmpty) {
// //       state = const AsyncData(false);
// //       return LoginBiometricResult.needFirstLogin;
// //     }

// //     // User OFF korle direct OFF
// //     if (value == false) {
// //       await storage.write(
// //         _key(loginId),
// //         'false',
// //       );

// //       state = const AsyncData(false);
// //       return LoginBiometricResult.disabled;
// //     }

// //     // User ON korle biometric verify kore ON
// //     final biometricService = ref.read(biometricAuthServiceProvider);

// //     final available = await biometricService.isBiometricAvailable();

// //     if (!available) {
// //       return LoginBiometricResult.notAvailable;
// //     }

// //     final authenticated = await biometricService.authenticate(
// //       reason: 'Enable biometric login',
// //     );

// //     if (!authenticated) {
// //       return LoginBiometricResult.authFailed;
// //     }

// //     await storage.write(
// //       _key(loginId),
// //       'true',
// //     );

// //     state = const AsyncData(true);
// //     return LoginBiometricResult.enabled;
// //   }

  
// // }


// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:new_clean_architecture_riverpod_fintech/core/constants/logger.dart';

// import '../storage/storage_core/read_secure_data.dart';
// import '../storage/storage_core/secure_storage.dart';
// import 'biometric_auth_service.dart';

// enum LoginBiometricResult {
//   enabled,
//   disabled,
//   needFirstLogin,
//   notAvailable,
//   notEnrolled,
//   authFailed,
//   authCancelled,
//   lockedOut,
//   temporarilyUnavailable,
//   alreadyInProgress,
//   error,
// }

// class LoginBiometricSettingState {
//   final bool isEnabled;
//   final bool hasSavedCredentials;
//   final bool isUpdating;
//   final DeviceAuthInfo deviceAuthInfo;

//   const LoginBiometricSettingState({
//     required this.isEnabled,
//     required this.hasSavedCredentials,
//     required this.isUpdating,
//     required this.deviceAuthInfo,
//   });

//   factory LoginBiometricSettingState.initial() {
//     return const LoginBiometricSettingState(
//       isEnabled: false,
//       hasSavedCredentials: false,
//       isUpdating: false,
//       deviceAuthInfo: DeviceAuthInfo.unavailable(),
//     );
//   }

//   LoginBiometricSettingState copyWith({
//     bool? isEnabled,
//     bool? hasSavedCredentials,
//     bool? isUpdating,
//     DeviceAuthInfo? deviceAuthInfo,
//   }) {
//     return LoginBiometricSettingState(
//       isEnabled: isEnabled ?? this.isEnabled,
//       hasSavedCredentials:
//           hasSavedCredentials ?? this.hasSavedCredentials,
//       isUpdating: isUpdating ?? this.isUpdating,
//       deviceAuthInfo: deviceAuthInfo ?? this.deviceAuthInfo,
//     );
//   }
// }

// final loginBiometricProvider = AsyncNotifierProvider<
//     LoginBiometricController,
//     LoginBiometricSettingState>(
//   LoginBiometricController.new,
// );

// class LoginBiometricController  extends AsyncNotifier<LoginBiometricSettingState> {
//   String _key(String loginId) {
//     return 'login_biometric_enabled_$loginId';
//   }

//   @override
//   Future<LoginBiometricSettingState> build() async {
//     final storage = ref.watch(secureStorageProvider);

//     /*
//      * watch ব্যবহার করা হয়েছে, যাতে credentials provider invalidate হলে
//      * setting আবার build হয়।
//      */
//     final credentials = await ref.watch(
//       userLoginCredentialsprovider.future,
//     );

//     final authService = ref.read(biometricAuthServiceProvider);
//     final deviceAuthInfo = await authService.getDeviceAuthInfo();

//     final loginId = credentials?.loginID?.trim() ?? '';
//     final password = credentials?.password?.trim() ?? '';

//     final hasSavedCredentials =
//         loginId.isNotEmpty && password.isNotEmpty;

//     /*
//      * Email/login ID এবং password secure storage-এ না থাকলে
//      * Face ID/Fingerprint login enable হবে না।
//      */
//     if (!hasSavedCredentials) {
//       return LoginBiometricSettingState(
//         isEnabled: false,
//         hasSavedCredentials: false,
//         isUpdating: false,
//         deviceAuthInfo: deviceAuthInfo,
//       );
//     }

//     /*
//      * Device support না করলে অথবা user method setup না করলে
//      * setting enabled দেখানো হবে না।
//      */
//     if (!deviceAuthInfo.isReady) {
//       return LoginBiometricSettingState(
//         isEnabled: false,
//         hasSavedCredentials: true,
//         isUpdating: false,
//         deviceAuthInfo: deviceAuthInfo,
//       );
//     }

//     final savedValue = await storage.read(
//       _key(loginId),
//     );

//     /*
//      * User manually OFF করলে OFF থাকবে।
//      * আগে কোনো value save না থাকলে credentials থাকার কারণে auto ON হবে।
//      */
//     final isEnabled = savedValue != 'false';

//     return LoginBiometricSettingState(
//       isEnabled: isEnabled,
//       hasSavedCredentials: true,
//       isUpdating: false,
//       deviceAuthInfo: deviceAuthInfo,
//     );
//   }

//   Future<LoginBiometricResult> setLoginBiometricEnabled(
//     bool value,
//   ) async {
//     final previousState = state.asData?.value;
//     Logger(key: "previousState", value: previousState);

//     if (previousState != null) {
//       state = AsyncData(
//         previousState.copyWith(isUpdating: true),
//       );
//     }

//     try {
//       final storage = ref.read(secureStorageProvider);

//       final credentials = await ref.read(
//         userLoginCredentialsprovider.future,
//       );

//       final authService = ref.read(biometricAuthServiceProvider);
//       final deviceAuthInfo =
//           await authService.getDeviceAuthInfo();

//       final loginId = credentials?.loginID?.trim() ?? '';
//       final password = credentials?.password?.trim() ?? '';

//       final hasSavedCredentials =
//           loginId.isNotEmpty && password.isNotEmpty;

//       if (!hasSavedCredentials) {
//         state = AsyncData(
//           LoginBiometricSettingState(
//             isEnabled: false,
//             hasSavedCredentials: false,
//             isUpdating: false,
//             deviceAuthInfo: deviceAuthInfo,
//           ),
//         );

//         return LoginBiometricResult.needFirstLogin;
//       }

//       /*
//        * OFF করার জন্য verification লাগবে না।
//        */
//       if (!value) {
//         await storage.write(
//           _key(loginId),
//           'false',
//         );

//         state = AsyncData(
//           LoginBiometricSettingState(
//             isEnabled: false,
//             hasSavedCredentials: true,
//             isUpdating: false,
//             deviceAuthInfo: deviceAuthInfo,
//           ),
//         );

//         return LoginBiometricResult.disabled;
//       }

//       if (!deviceAuthInfo.isSupported) {
//         state = AsyncData(
//           LoginBiometricSettingState(
//             isEnabled: false,
//             hasSavedCredentials: true,
//             isUpdating: false,
//             deviceAuthInfo: deviceAuthInfo,
//           ),
//         );

//         return LoginBiometricResult.notAvailable;
//       }

//       if (!deviceAuthInfo.hasEnrolledMethod) {
//         state = AsyncData(
//           LoginBiometricSettingState(
//             isEnabled: false,
//             hasSavedCredentials: true,
//             isUpdating: false,
//             deviceAuthInfo: deviceAuthInfo,
//           ),
//         );

//         return LoginBiometricResult.notEnrolled;
//       }

//       final methodName = deviceAuthInfo.methodName;

//       final authResult = await authService.authenticate(
//         reason: 'Confirm your identity to enable $methodName login',
//       );

//       switch (authResult.status) {
//         case DeviceAuthAttemptStatus.success:
//           await storage.write(
//             _key(loginId),
//             'true',
//           );

//           state = AsyncData(
//             LoginBiometricSettingState(
//               isEnabled: true,
//               hasSavedCredentials: true,
//               isUpdating: false,
//               deviceAuthInfo: authResult.info,
//             ),
//           );

//           return LoginBiometricResult.enabled;

//         case DeviceAuthAttemptStatus.notSupported:
//           return _setFailedState(
//             deviceAuthInfo: authResult.info,
//             result: LoginBiometricResult.notAvailable,
//           );

//         case DeviceAuthAttemptStatus.notEnrolled:
//           return _setFailedState(
//             deviceAuthInfo: authResult.info,
//             result: LoginBiometricResult.notEnrolled,
//           );

//         case DeviceAuthAttemptStatus.cancelled:
//           return _setFailedState(
//             deviceAuthInfo: authResult.info,
//             result: LoginBiometricResult.authCancelled,
//           );

//         case DeviceAuthAttemptStatus.lockedOut:
//           return _setFailedState(
//             deviceAuthInfo: authResult.info,
//             result: LoginBiometricResult.lockedOut,
//           );

//         case DeviceAuthAttemptStatus.temporarilyUnavailable:
//           return _setFailedState(
//             deviceAuthInfo: authResult.info,
//             result: LoginBiometricResult.temporarilyUnavailable,
//           );

//         case DeviceAuthAttemptStatus.alreadyInProgress:
//           return _setFailedState(
//             deviceAuthInfo: authResult.info,
//             result: LoginBiometricResult.alreadyInProgress,
//           );

//         case DeviceAuthAttemptStatus.failed:
//           return _setFailedState(
//             deviceAuthInfo: authResult.info,
//             result: LoginBiometricResult.authFailed,
//           );

//         case DeviceAuthAttemptStatus.error:
//           return _setFailedState(
//             deviceAuthInfo: authResult.info,
//             result: LoginBiometricResult.error,
//           );
//       }
//     } catch (_) {
//       state = AsyncData(
//         previousState?.copyWith(isUpdating: false) ??
//             LoginBiometricSettingState.initial(),
//       );

//       return LoginBiometricResult.error;
//     }
//   }

//   LoginBiometricResult _setFailedState({
//     required DeviceAuthInfo deviceAuthInfo,
//     required LoginBiometricResult result,
//   }) {
//     state = AsyncData(
//       LoginBiometricSettingState(
//         isEnabled: false,
//         hasSavedCredentials: true,
//         isUpdating: false,
//         deviceAuthInfo: deviceAuthInfo,
//       ),
//     );

//     return result;
//   }

//   void refresh() {
//     ref.invalidateSelf();
//   }
// }


import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/storage_core/secure_storage.dart';
import 'biometric_auth_service.dart';

enum BiometricSettingResult {
  enabled,
  disabled,
  notSupported,
  notEnrolled,
  authFailed,
  authCancelled,
  lockedOut,
  temporarilyUnavailable,
  alreadyInProgress,
  error,
}

class BiometricSettingState {
  final bool isEnabled;
  final bool isUpdating;
  final DeviceAuthInfo deviceInfo;

  const BiometricSettingState({
    required this.isEnabled,
    required this.isUpdating,
    required this.deviceInfo,
  });

  factory BiometricSettingState.initial() {
    return const BiometricSettingState(
      isEnabled: false,
      isUpdating: false,
      deviceInfo: DeviceAuthInfo.unavailable(),
    );
  }

  BiometricSettingState copyWith({
    bool? isEnabled,
    bool? isUpdating,
    DeviceAuthInfo? deviceInfo,
  }) {
    return BiometricSettingState(
      isEnabled: isEnabled ?? this.isEnabled,
      isUpdating: isUpdating ?? this.isUpdating,
      deviceInfo: deviceInfo ?? this.deviceInfo,
    );
  }
}

final biometricSettingProvider = AsyncNotifierProvider<
    BiometricSettingController,
    BiometricSettingState>(
  BiometricSettingController.new,
);

class BiometricSettingController
    extends AsyncNotifier<BiometricSettingState> {
  static const String _storageKey =
      'wallet_biometric_security_enabled';

  @override
  Future<BiometricSettingState> build() async {
    final storage = ref.read(secureStorageProvider);

    final authService = ref.read(
      biometricAuthServiceProvider,
    );

    final deviceInfo =
        await authService.getDeviceAuthInfo();

    final savedValue = await storage.read(_storageKey);

    /*
     * First time:
     * কোনো value save না থাকলে default ON.
     *
     * User manually OFF করলে savedValue হবে "false".
     */
    final userPreferenceEnabled = savedValue != 'false';

    final isEnabled =
        userPreferenceEnabled && deviceInfo.isReady;

    /*
     * Device ready এবং first time হলে explicit true save করা।
     * Device ready না হলে কিছু save হবে না।
     */
    if (savedValue == null && deviceInfo.isReady) {
      await storage.write(
        _storageKey,
        'true',
      );
    }

    return BiometricSettingState(
      isEnabled: isEnabled,
      isUpdating: false,
      deviceInfo: deviceInfo,
    );
  }

  Future<BiometricSettingResult> setEnabled(
    bool value,
  ) async {
    final previousState =
        state.asData?.value ??
        BiometricSettingState.initial();

    state = AsyncData(
      previousState.copyWith(isUpdating: true),
    );

    try {
      final storage = ref.read(secureStorageProvider);

      final authService = ref.read(
        biometricAuthServiceProvider,
      );

      final deviceInfo =
          await authService.getDeviceAuthInfo();

      /*
       * OFF করার জন্য authentication লাগবে না।
       */
      if (!value) {
        await storage.write(
          _storageKey,
          'false',
        );

        state = AsyncData(
          BiometricSettingState(
            isEnabled: false,
            isUpdating: false,
            deviceInfo: deviceInfo,
          ),
        );

        return BiometricSettingResult.disabled;
      }

      /*
       * ON করার আগে device check।
       */
      if (!deviceInfo.isSupported) {
        return _completeFailedUpdate(
          deviceInfo: deviceInfo,
          result: BiometricSettingResult.notSupported,
        );
      }

      if (!deviceInfo.hasEnrolledMethod) {
        return _completeFailedUpdate(
          deviceInfo: deviceInfo,
          result: BiometricSettingResult.notEnrolled,
        );
      }

      /*
       * User switch ON করলে একবার verification হবে।
       */
      final authResult = await authService.authenticate(
        reason:
            'Confirm your identity to enable ${deviceInfo.methodName}',
      );

      if (authResult.isSuccess) {
        await storage.write(
          _storageKey,
          'true',
        );

        state = AsyncData(
          BiometricSettingState(
            isEnabled: true,
            isUpdating: false,
            deviceInfo: authResult.deviceInfo,
          ),
        );

        return BiometricSettingResult.enabled;
      }

      return _handleAuthenticationFailure(authResult);
    } catch (_) {
      state = AsyncData(
        previousState.copyWith(isUpdating: false),
      );

      return BiometricSettingResult.error;
    }
  }

  BiometricSettingResult _handleAuthenticationFailure(
    DeviceAuthResult result,
  ) {
    switch (result.status) {
      case DeviceAuthStatus.notSupported:
        return _completeFailedUpdate(
          deviceInfo: result.deviceInfo,
          result: BiometricSettingResult.notSupported,
        );

      case DeviceAuthStatus.notEnrolled:
        return _completeFailedUpdate(
          deviceInfo: result.deviceInfo,
          result: BiometricSettingResult.notEnrolled,
        );

      case DeviceAuthStatus.cancelled:
        return _completeFailedUpdate(
          deviceInfo: result.deviceInfo,
          result: BiometricSettingResult.authCancelled,
        );

      case DeviceAuthStatus.lockedOut:
        return _completeFailedUpdate(
          deviceInfo: result.deviceInfo,
          result: BiometricSettingResult.lockedOut,
        );

      case DeviceAuthStatus.temporarilyUnavailable:
        return _completeFailedUpdate(
          deviceInfo: result.deviceInfo,
          result:
              BiometricSettingResult.temporarilyUnavailable,
        );

      case DeviceAuthStatus.alreadyInProgress:
        return _completeFailedUpdate(
          deviceInfo: result.deviceInfo,
          result:
              BiometricSettingResult.alreadyInProgress,
        );

      case DeviceAuthStatus.failed:
        return _completeFailedUpdate(
          deviceInfo: result.deviceInfo,
          result: BiometricSettingResult.authFailed,
        );

      case DeviceAuthStatus.error:
        return _completeFailedUpdate(
          deviceInfo: result.deviceInfo,
          result: BiometricSettingResult.error,
        );

      case DeviceAuthStatus.success:
        return BiometricSettingResult.enabled;
    }
  }

  BiometricSettingResult _completeFailedUpdate({
    required DeviceAuthInfo deviceInfo,
    required BiometricSettingResult result,
  }) {
    state = AsyncData(
      BiometricSettingState(
        isEnabled: false,
        isUpdating: false,
        deviceInfo: deviceInfo,
      ),
    );

    return result;
  }

  void refresh() {
    ref.invalidateSelf();
  }
}