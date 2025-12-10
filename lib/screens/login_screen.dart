import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tala_ai/providers/auth_provider.dart';

import '../widgets/buttons/tala_btn.dart';
import '../widgets/textFields/tala_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  StreamSubscription? _streamSubscription;
  String? emailError;
  String? passwordError;

  @override
  void initState() {
    super.initState();
    // Listen to auth state changes
    _streamSubscription = Provider.of<AuthProvider>(context, listen: false)
        .userStream
        .listen((user) {
          if (user != null && mounted) {
            // Close loading dialog first
            _hideLoadingDialog(context);

            // Then close login screen
            Navigator.of(context).pop();
          }
        });
  }

  @override
  void dispose() {
    // Cancel the subscription to avoid memory leaks
    _streamSubscription?.cancel();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _login(BuildContext context) async {
    final auth = Provider.of<AuthProvider>(context, listen: false);

    setState(() {
      emailError = _emailController.text.isEmpty ? 'Email is required' : null;
      passwordError = _passwordController.text.isEmpty
          ? 'Password is required'
          : null;
    });

    if (emailError != null || passwordError != null) return;

    _showLoadingDialog(context);

    try {
      await auth.signInWithEmailAndPassword(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );
      // ✅ SUCCESS:
      // dialog will close automatically when userStream triggers Navigator.pop()
    } catch (e) {
      _hideLoadingDialog(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
      );
    }
  }

  void _showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.3),
      builder: (_) {
        return Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.9, end: 1),
            duration: const Duration(milliseconds: 150),
            builder: (_, scale, child) {
              return Transform.scale(scale: scale, child: child);
            },
            child: Container(
              width: 260,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                spacing: 20,
                children: const [
                  CircularProgressIndicator(color: Color(0xFF4F200D)),
                  Text(
                    'Checking… Please wait',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Rubik',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF4F200D),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _hideLoadingDialog(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFFFFD93D),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              // Custom behavior
              Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
            },
          ),
        ),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image(
                  image: AssetImage("assets/images/logo_x1024.png"),
                  width: 75,
                  color: Color(0xFF4F200D),
                ),
                RichText(
                  text: TextSpan(
                    text: "S",
                    style: TextStyle(
                      fontFamily: 'Copperplate_Gothic_Bold',
                      fontSize: 28,
                      color: Color(0xFF4F200C),
                    ),
                    children: [
                      TextSpan(text: "IGN IN", style: TextStyle(fontSize: 24)),
                    ],
                  ),
                ),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontFamily: 'Rubik',
                      fontSize: 16,
                      color: Color(0xFF818181),
                    ),
                    text: "Access your ",
                    children: [
                      TextSpan(
                        text: "NEMSU ",
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(text: "enrollment guide instantly! Sign in to "),
                      TextSpan(
                        text: "TalaAI ",
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(text: "to start."),
                    ],
                  ),
                ),

                SizedBox(height: 40),

                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: TalaTextField(
                    controller: _emailController,
                    label: ' Email',
                    errorText: emailError,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: TalaTextField(
                    controller: _passwordController,
                    label: ' Password',
                    isPassword: true,
                    errorText: passwordError,
                  ),
                ),

                SizedBox(height: 40),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: TalaButton(
                    onTap: () => _login(context),
                    height: 60,
                    width: double.infinity,
                    child: const Image(
                      image: AssetImage("assets/images/login_btn_txt.png"),
                      height: 28,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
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
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.pushNamed(context, '/register');
                              },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
