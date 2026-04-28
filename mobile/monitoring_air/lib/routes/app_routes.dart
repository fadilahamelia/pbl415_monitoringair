import 'package:flutter/material.dart';
import 'package:hydrosmart_iot/features/notification/presentation/notification_screen.dart';
import 'package:hydrosmart_iot/features/sensor/presentation/sensor_screen.dart';
import '../features/splash/presentation/splash_screen.dart';
import '../features/auth/presentation/login_screen.dart';
import '../core/navigation/main_navigation_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String sensor = '/sensor';
  static const String navAlert = '/notifikasi';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case dashboard:
        return MaterialPageRoute(builder: (_) => const MainNavigationScreen());
      case sensor:
        return MaterialPageRoute(builder: (_) => const SensorScreen());
      case navAlert:
        return MaterialPageRoute(builder: (_) => const NotificationScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
