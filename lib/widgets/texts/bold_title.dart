import 'package:flutter/material.dart';

class BoldTitle extends StatelessWidget {
  const BoldTitle({super.key, this.action});

  final List<Widget>? action;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Your Progress",
          style: TextStyle(
            fontFamily: 'Rubik',
            fontSize: 26,
            color: Color(0xFF4F200D),
            fontWeight: FontWeight.bold,
          ),
        ),
        ...?action,
      ],
    );
  }
}
