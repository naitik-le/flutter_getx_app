import 'package:flutter_getx_app/core/enums/app_enums.dart';

class AppConfig {
  static late AppEnvironment environment;
  static late String baseUrl;
  static late String appName;

  static void initialize(AppEnvironment env) {
    environment = env;
    switch (env) {
      case AppEnvironment.dev:
        baseUrl = 'https://fakestoreapi.com';
        appName = 'GetX App [DEV]';
        break;
      case AppEnvironment.qa:
        baseUrl = 'https://fakestoreapi.com';
        appName = 'GetX App [QA]';
        break;
      case AppEnvironment.prod:
        baseUrl = 'https://fakestoreapi.com';
        appName = 'GetX Clean App';
        break;
    }
  }

  static bool get isDev => environment == AppEnvironment.dev;
  static bool get isQa => environment == AppEnvironment.qa;
  static bool get isProd => environment == AppEnvironment.prod;
}
