import 'package:flutter/material.dart';

class CustomInkWellButton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final double height;
  final double fontSize;

  const CustomInkWellButton({
    super.key,
    required this.onTap,
    required this.text,
    this.backgroundColor = Colors.blue,
    this.textColor = Colors.white,
    this.height = 50.0,
    this.fontSize = 16.0,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(8.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8.0),
        child: Container(
          height: height,
          alignment: Alignment.center,
          width: double.infinity,
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}