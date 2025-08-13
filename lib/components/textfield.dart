import 'package:flutter/material.dart';

class Textfield extends StatelessWidget {
  final String hintText;
  final String fieldTitle;


  const Textfield({
    super.key,
    required this.hintText,
    required this.fieldTitle
    });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        label: Text(
          fieldTitle,
          style: TextStyle(color: Color(0xff600e10)),
          ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).colorScheme.primary)
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).colorScheme.primary)
        ),
        hintText: hintText,
        hintStyle: TextStyle(color: Color(0xff9c9c9c))
      ),
      validator: (value) {},
    );
  }
}