import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:tala_ai/widgets/texts/footer.dart';

import '../widgets/buttons/tala_btn.dart';
import 'loading_screen.dart';

class StartingScreen extends StatefulWidget {
  const StartingScreen({super.key});

  @override
  State<StartingScreen> createState() => _StartingScreenState();
}

class _StartingScreenState extends State<StartingScreen> {
  bool _assetsReady = false;

  void goToLogin() {
    Navigator.pushNamed(context, '/login');
  }

  void goToRegister() {
    Navigator.pushNamed(context, '/register');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Check if assets are already loaded to prevent re-loading on every rebuild.
    if (!_assetsReady) {
      _loadAssets();
    }
  }

  Future<void> _loadAssets() async {
    // Pre-cache the large logo image.
    await precacheImage(
      const AssetImage("assets/images/tala_ai_logo_colored.png"),
      context,
    );

    // Once all assets are loaded and the widget is still on screen, update the state.
    if (mounted) {
      setState(() {
        _assetsReady = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // This outer structure remains the same to keep the background consistent.
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFFD93D), Color(0xFFF6F1E9)],
                stops: [-0.5, 1.0],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            // Conditionally show content based on whether assets are loaded.
            child: _assetsReady ? _buildContent() : LoadingScreen(),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        _startingHero(),
        _buttons(),

        // Footer
        Footer(),
        SizedBox(height: 10), // footers padding
      ],
    );
  }

  Expanded _buttons() {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: TalaButton(
              onTap: goToLogin,
              height: 60,
              width: double.infinity,
              child: const Image(
                image: AssetImage("assets/images/sign_in_btn_txt.png"),
                height: 28,
              ),
            ),
          ),
          const SizedBox(height: 10),
          RichText(
            text: TextSpan(
              text: "Don't have an account? ",
              style: const TextStyle(
                fontFamily: 'Rubik',
                fontSize: 16,
                color: Color(0xFF818181),
              ),
              children: [
                TextSpan(
                  text: "Sign Up",
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF4F200D),
                  ),
                  recognizer: TapGestureRecognizer()..onTap = goToRegister,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Expanded _startingHero() {
    return Expanded(
      child: Stack(
        children: [
          // Logo
          const Padding(
            padding: EdgeInsets.only(bottom: 28),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Image(
                image: AssetImage("assets/images/tala_ai_logo_colored.png"),
                height: 280,
              ),
            ),
          ),

          // Welcome Text
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                RichText(
                  text: TextSpan(
                    text: "W",
                    style: TextStyle(
                      fontFamily: 'Copperplate_Gothic_Bold',
                      fontSize: 36,
                      color: Color(0xFF4F200C),
                    ),
                    children: [
                      TextSpan(
                        text: "ELCOME BACK",
                        style: TextStyle(fontSize: 30),
                      ),
                    ],
                  ),
                ),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontFamily: 'Rubik',
                      fontSize: 18,
                      color: Color(0xFF818181),
                    ),
                    text: "Sign in to continue with ",
                    children: [
                      TextSpan(
                        text: "TalaAI",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF4F200D),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
