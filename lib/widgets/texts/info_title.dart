import 'package:flutter/material.dart';

class InfoTitle extends StatelessWidget {
  const InfoTitle({super.key, this.info, required this.label});

  final String label;
  final String? info;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Rubik',
            fontSize: 18,
            color: const Color(0xFF4F200D),
          ),
        ),
        Text(
          info ?? 'N/A',
          style: TextStyle(
            fontFamily: 'Rubik',
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF4F200D),
          ),
        ),
      ],
    );
  }
}
