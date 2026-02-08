import 'package:flutter/material.dart';

import 'package:sadaqo_app/screens/welcome_screen.dart';
import 'package:sadaqo_app/screens/login_screen.dart';
import 'package:sadaqo_app/screens/register_screen.dart';
import 'package:sadaqo_app/screens/dashboard_screen.dart';
import 'package:sadaqo_app/screens/donate_screen.dart';
import 'package:sadaqo_app/screens/profile_screen.dart';

import 'package:sadaqo_app/widgets/auth_guard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const String appTitle = 'Horn of Charity';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appTitle,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        final name = settings.name ?? '/';

        // =========
        // PUBLIC
        // =========
        if (name == '/') {
          return MaterialPageRoute(builder: (_) => const WelcomeScreen());
        }
        if (name == '/login') {
          return MaterialPageRoute(builder: (_) => const LoginScreen());
        }
        if (name == '/register') {
          return MaterialPageRoute(builder: (_) => const RegisterScreen());
        }

        // =========
        // PROTECTED
        // =========
        if (name == '/dashboard') {
          return MaterialPageRoute(
            builder: (_) => const AuthGuard(child: DashboardScreen()),
          );
        }
        if (name == '/donate') {
          return MaterialPageRoute(
            builder: (_) => const AuthGuard(child: DonateScreen()),
          );
        }
        if (name == '/profile') {
          return MaterialPageRoute(
            builder: (_) => const AuthGuard(child: ProfileScreen()),
          );
        }

        // =========
        // FALLBACK
        // =========
        return MaterialPageRoute(builder: (_) => const WelcomeScreen());
      },
    );
  }
}
