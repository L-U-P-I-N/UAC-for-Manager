import 'package:flutter/material.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:united_accredited_company_manager_app/features/auth/presentation/pages/login_screen.dart';
// import 'package:united_accredited_company_manager_app/features/authentication/login_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          AnimatedSplashScreen(
            splash: Image.asset(
              'assets/images/logo.png',
              height: 250,
              width: 250,
            ),
            backgroundColor: const Color.fromARGB(0, 251, 241, 240),
            duration: 3500,
            splashTransition: SplashTransition.fadeTransition,
            splashIconSize: 500,
            nextScreen:  LoginPage(),
          ),
        ],
      ),
    );
  }
}