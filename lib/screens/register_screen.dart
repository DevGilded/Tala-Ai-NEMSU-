import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tala_ai/providers/auth_provider.dart';

import '../widgets/buttons/tala_btn.dart';
import '../widgets/textFields/tala_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String? firstNameError;
  String? lastNameError;
  String? emailError;
  String? passwordError;
  String? confirmPasswordError;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _register(BuildContext context) async {
    final auth = Provider.of<AuthProvider>(context, listen: false);

    setState(() {
      firstNameError = _firstNameController.text.isEmpty
          ? 'First name is required'
          : null;
      lastNameError = _lastNameController.text.isEmpty
          ? 'Last name is required'
          : null;
      emailError = _emailController.text.isEmpty ? 'Email is required' : null;
      passwordError = _passwordController.text.length < 6
          ? 'Password must be at least 6 characters'
          : null;
      confirmPasswordError =
          _confirmPasswordController.text != _passwordController.text
          ? 'Passwords do not match'
          : null;
    });

    if (firstNameError != null ||
        lastNameError != null ||
        emailError != null ||
        passwordError != null ||
        confirmPasswordError != null) {
      return;
    }

    _showLoadingDialog(context);

    try {
      await auth.createUserWithProfile(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
      );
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
      useRootNavigator: true,
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.3),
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
    Navigator.of(context, rootNavigator: true).pop();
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
                  image: const AssetImage("assets/images/logo_x1024.png"),
                  width: 75,
                  color: const Color(0xFF4F200D),
                ),

                const SizedBox(height: 10),

                RichText(
                  text: TextSpan(
                    text: "S",
                    style: const TextStyle(
                      fontFamily: 'Copperplate_Gothic_Bold',
                      fontSize: 28,
                      color: Color(0xFF4F200C),
                    ),
                    children: const [
                      TextSpan(text: "IGN UP", style: TextStyle(fontSize: 24)),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontFamily: 'Rubik',
                      fontSize: 16,
                      color: Color(0xFF818181),
                    ),
                    text: "Get free, personalized assistance for your ",
                    children: [
                      TextSpan(
                        text: "NEMSU ",
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(text: "enrollment! Sign up for "),
                      TextSpan(
                        text: "TalaAI ",
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(text: "to start."),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: TalaTextField(
                    controller: _firstNameController,
                    label: 'First Name',
                    errorText: firstNameError,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: TalaTextField(
                    controller: _lastNameController,
                    label: 'Last Name',
                    errorText: lastNameError,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: TalaTextField(
                    controller: _emailController,
                    label: 'Email',
                    errorText: emailError,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: TalaTextField(
                    controller: _passwordController,
                    label: 'Password',
                    isPassword: true,
                    errorText: passwordError,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: TalaTextField(
                    controller: _confirmPasswordController,
                    label: 'Confirm Password',
                    isPassword: true,
                    errorText: confirmPasswordError,
                  ),
                ),

                const SizedBox(height: 40),

                TalaButton(
                  height: 60,
                  width: double.infinity,
                  onTap: () => _register(context),
                  child: const Image(
                    image: AssetImage("assets/images/sign_up_btn_txt.png"),
                    height: 28,
                  ),
                ),

                const SizedBox(height: 20),

                Center(
                  child: RichText(
                    text: TextSpan(
                      text: "Already have an account? ",
                      style: const TextStyle(
                        fontFamily: 'Rubik',
                        fontSize: 16,
                        color: Color(0xFF818181),
                      ),
                      children: [
                        TextSpan(
                          text: "Sign In",
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF4F200D),
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pushNamed(context, '/login');
                            },
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
