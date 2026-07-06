import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/config/app_config.dart';
import 'core/enums/app_enums.dart';
import 'core/network/dio_client.dart';
import 'core/router/app_router.dart';
import 'core/router/route_names.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/size_config.dart';

void mainCommon(AppEnvironment env) {
  WidgetsFlutterBinding.ensureInitialized();
  AppConfig.initialize(env);

  // Inject global network client dependency
  Get.put(DioClient());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppConfig.appName,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: RouteNames.initial,
      getPages: AppRouter.routes,
      defaultTransition: Transition.cupertino,
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        // Initialize responsive sizing once at root
        SizeConfig.init(context);
        return child ?? const SizedBox.shrink();
      },
    );
  }
}
