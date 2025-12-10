import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';

import '../main.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash: Column(
        children: [
          // Center(
          //   child: Image(
          //     image: AssetImage("assets/images/tala_ai_logo_colored.png"),
          //     height: 250,
          //   ),
          // ),
        ],
      ),
      splashIconSize: 250,
      backgroundColor: Color(0xFFF6F1E9),
      nextScreen: const AuthWrapper(),
      splashTransition: SplashTransition.fadeTransition,
    );
  }
}
