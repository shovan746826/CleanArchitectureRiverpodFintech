import 'package:flutter/material.dart';

/// Attached to [MaterialApp.navigatorKey] so routes can be pushed from overlays
/// (e.g. request-respond snackbar) where caller [BuildContext] may not include a [Navigator].
final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();
