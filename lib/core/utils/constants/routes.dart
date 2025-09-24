import 'package:flutter/material.dart';
import 'package:medical/features/home/presentation/screen/home_screen.dart';
import 'package:medical/features/login/presentation/screen/login_screen.dart';
import 'package:medical/features/signup/presentation/screen/signup_screen.dart';

class Routes {
  static const String homeRoute = '/home';
  static const String loginRoute = '/login';
  static const String signupRoute = '/signup';

  static Map<String, WidgetBuilder> get routes => {
    homeRoute: (context) => const HomeScreen(),
    loginRoute: (context) => const LoginScreen(),
    signupRoute: (context) => const SignupScreen(),
  };
}
