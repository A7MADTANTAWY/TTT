import 'package:flutter/material.dart';
import 'package:shopery/features/auth/screens/login_screen.dart';
import 'package:shopery/features/auth/screens/signup_screen.dart';
import 'package:shopery/features/auth/screens/splash_screen.dart';

class AppRoutes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case '/home':
      //  return MaterialPageRoute(builder: (_) => const ());
      case '/signup':
        return MaterialPageRoute(builder: (_) => SignUpScreen());
      case '/login':
        return MaterialPageRoute(builder: (_) => LoginScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Not Found')),
            body: const Center(child: Text('Page not found')),
          ),
        );
    }
  }
}
