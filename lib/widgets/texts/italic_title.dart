import 'package:flutter/material.dart';

class ItalicTitle extends StatelessWidget {
  const ItalicTitle({super.key, this.action, this.title});

  final List<Widget>? action;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title ?? "Kamusta, 👋",
          overflow: TextOverflow.clip,
          style: TextStyle(
            fontFamily: 'Rubik',
            fontSize: 26,
            color: Color(0xFF4F200D),
            fontStyle: FontStyle.italic,
          ),
        ),
        ...?action,
      ],
    );
  }
}
