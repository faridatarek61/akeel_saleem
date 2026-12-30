

import 'package:akel_saleem/core/bloc_observer.dart';
import 'package:akel_saleem/core/data/injectable/injectable.dart';
import 'package:akel_saleem/core/hive_storage/hive_token.dart';
import 'package:akel_saleem/core/notification/messaging_config.dart';
import 'package:akel_saleem/features/shared_features/Chane_language/controller/locale_controller.dart';
import 'package:akel_saleem/firebase_options.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/routes/router.dart';
import 'package:akel_saleem/utils/style/auto_scaler.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    FirebaseMessaging.onBackgroundMessage(MessagingConfig.messageHandler);
  } catch (e) {
    debugPrint('Firebase initialization failed: $e');
  }

  configureDependencies();
  Bloc.observer = MyBlocObserver();
  await EasyLocalization.ensureInitialized();
  await Hive.initFlutter();
  await TokenStorage.init();
  if (kDebugMode) {
    debugPrint('TOKEN: ${TokenStorage.token}');
  }

  try {
    await MessagingConfig.initFirebaseMessaging();
  } catch (e) {
    debugPrint('Firebase messaging init failed: $e');
  }

  runApp(

    EasyLocalization(
      supportedLocales: LocaleController.supportedLocales,
      path: 'assets/translation',
      fallbackLocale: LocaleController.defaultLanguage.locale,
      startLocale: LocaleController.defaultLanguage.locale,
      child: AutoScaler(child: MyApp()),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){    FocusScope.of(context).unfocus();
      },
      child: MaterialApp(
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(fontFamily: 'Ping AR + LT'),
        title: 'appTitle'.tr(),
        locale: context.locale,
        supportedLocales: context.supportedLocales,
        localizationsDelegates: context.localizationDelegates,
        onGenerateRoute: manageRoutes,
        initialRoute: AppRoutes.LogosplashScreen
        ,



      ),
    );
  }
}
