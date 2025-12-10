import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';

class TalaTextField extends StatelessWidget {
  const TalaTextField({
    super.key,
    required TextEditingController controller,
    this.label,
    this.isPassword,
    this.passwordCharacter,
    this.errorText,
  }) : _controller = controller;

  final TextEditingController _controller;
  final String? label;
  final bool? isPassword;
  final String? passwordCharacter;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final InputBorder defaultUnderlineInputBorder = const UnderlineInputBorder(
      borderSide: BorderSide(color: Color(0xFF818181), width: 2),
    );
    final TextStyle defaultStyle = const TextStyle(
      fontFamily: 'Rubik',
      fontSize: 24,
    );

    final authError = context.watch<AuthProvider>().authError;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (authError != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authError),
            backgroundColor: Colors.red,
          ),
        );

        context.read<AuthProvider>().clearError();
      }
    });


    return TextField(
      controller: _controller,
      obscureText: isPassword ?? false,
      obscuringCharacter: passwordCharacter ?? '●',
      style: defaultStyle,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: defaultStyle.copyWith(fontSize: 20),
        floatingLabelStyle: const TextStyle(
          fontFamily: 'Rubik',
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.auto,

        errorText: errorText,

        enabledBorder: defaultUnderlineInputBorder,
        focusedBorder: defaultUnderlineInputBorder,

        errorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2),
        ),
        focusedErrorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2),
        ),
      ),
    );
  }
}
