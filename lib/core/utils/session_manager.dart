import 'dart:async';

import '../../routes/app_routes.dart';
import '../../routes/route_names.dart';
import '../storage/storage_core/secure_storage.dart';

class SessionManager {
  SessionManager._();

  static Completer<void>? _logoutCompleter;

  static Future<void> autoLogOut() async {
    if (_logoutCompleter != null) {
      return _logoutCompleter!.future;
    }

    _logoutCompleter = Completer<void>();

    try {
      await SecureStorageService.instance.clearAll();

      AppRouter.router.goNamed(RouteNames.countryList);

      _logoutCompleter!.complete();
    } catch (e, s) {
      _logoutCompleter!.completeError(e, s);
      rethrow;
    } finally {
      _logoutCompleter = null;
    }
  }
}