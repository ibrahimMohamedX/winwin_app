import 'dart:ui';

import 'package:WinWin/Modules/auth/domain/entities/review_entitie.dart';
import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
import 'package:WinWin/Modules/categories/domain/entitie/product_entite.dart';
import 'package:WinWin/Modules/categories/domain/entitie/product_feature_entitie.dart';
import 'package:WinWin/core/services/cache/cache_helper.dart';
import 'package:WinWin/core/themes/app_thems.dart';
import 'package:WinWin/core/utils/configuration/data_configuration.dart';
import 'package:WinWin/core/utils/configuration/locator.dart';
import 'package:WinWin/core/utils/toast_manager.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:WinWin/core/routes/app_routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ProductEntiteAdapter());
  Hive.registerAdapter(ProductFeatureEntitieAdapter());
  Hive.registerAdapter(SellerEntitiyAdapter());
  Hive.registerAdapter(ReviewEntitieAdapter());
  await Hive.openBox<ProductEntite>(CacheHelper.KSavedBox);
  await CacheHelper.init();
  await Firebase.initializeApp();
  //* track flutter framwork erros
  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };
  //* Asynchronous errors
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  setupLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: initProviders(),
      child: MaterialApp.router(
        theme: AppThemes.lightTheme,
        debugShowCheckedModeBanner: false,
        //! routes file
        routerConfig: AppRoutes.routes,
        builder: (context, child) {
          ToastManager.context = context;
          return child!;
        },
      ),
    );
  }
}
