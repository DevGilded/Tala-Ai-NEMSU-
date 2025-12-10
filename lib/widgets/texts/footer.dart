import 'package:flutter/material.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "TalaAI v1.0.0 • made with ⭐ for students",
      style: TextStyle(
        fontFamily: 'Rubik',
        fontSize: 12,
        color: Color(0xFF9D9C99),
      ),
    );
  }
}
