import 'package:flutter/material.dart';

class ButtonWidget extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final double isWidth;
  final double isHeight;
  final ButtonStyle isButtonStyle;
  const ButtonWidget(
      {super.key,
        required this.onTap,
        required this.title,
        required this.isWidth,
        required this.isHeight,
        required this.isButtonStyle});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: isHeight,
      width: isWidth,
      child: ElevatedButton(
        style: isButtonStyle,
        onPressed: onTap,
        child: Text(title, textAlign: TextAlign.center),
      ),
    );
  }
}
