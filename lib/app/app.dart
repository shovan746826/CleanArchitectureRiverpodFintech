import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/constants/constants.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';
import 'package:new_clean_architecture_riverpod_fintech/routes/routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RootRestorationScope(
      restorationId: 'app_root_help_scope',
      child: MaterialApp.router(
        builder: (context, child) {
          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.dark,
              systemNavigationBarColor: Colors.black,
              systemNavigationBarIconBrightness: Brightness.light,
            ),
            child: MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
              child: child ?? const SizedBox.shrink(),
            ),
            // child: GlobalNetworkListener(
            //   child: child ?? const SizedBox.shrink(),
            // ),
          );
        },
        routerConfig: AppRouter.router,
        title: AppConstants.appTitle,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
      ),
    );
  }
}

/*
final wrappedChild = MediaQuery(
  data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
  child: child ?? const SizedBox(),
);

Issue Discussion:
-  Forgot password  User not receive system password email 
-  Add receiver screen a  chanage position add button (Show the top)
- Get Currency account details button (Change name my account)
- Apple nec pay app send to Device backgroud then reopen restore old screen (Show again login)
- Home screen top send button size change 
- Add money scren first screen get Starts button position change 
- Realtion ship system add brother
- Receiver bank acoount number validation - keyboard change 
- Payment type my blance change to from my blance 
- Tranction recipt copy not download 
- Navtgation ber account name change my account / my wallet 


*/
