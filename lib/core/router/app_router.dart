import 'package:bagaicha/features/personalization/screens/user_profile/profile_screen/user_profile.dart';
import 'package:flutter/material.dart';
import 'package:bagaicha/features/authentication/screens/login/login.dart';
import 'package:bagaicha/features/authentication/screens/login/signup.dart';
import 'package:bagaicha/features/store/screens/main_screen.dart';
import 'package:bagaicha/features/authentication/screens/login/auth_gate.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const AuthGate());

      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginPage());

      case '/signup':
        return MaterialPageRoute(builder: (_) => const SignupPage());

      case '/main':
        return MaterialPageRoute(builder: (_) => const MainScreen());

      case '/userProfile':
        return MaterialPageRoute(builder: (_) => const UserProfile());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("404 — Page not found"))),
        );
    }
  }
}
