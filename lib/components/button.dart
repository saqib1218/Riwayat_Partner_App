import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  final String text;
  final Color textColor;
  final Color color;
  final BoxBorder? border;

  final void Function()? onTap;

  const Button({
    super.key,
    required this.text,
    required this.textColor,
    required this.color,
    required this.onTap,
    this.border
    });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(40),
          border: border,
        ),
        padding: EdgeInsets.all(14),
        // margin: EdgeInsets.symmetric(horizontal: 30),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
