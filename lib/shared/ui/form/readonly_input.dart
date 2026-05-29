import 'package:flutter/material.dart';

class DemoReadonlyInput extends StatelessWidget {
  final String labelText;
  final String value;
  final Function()? onTap;
  final IconData? suffixIconData;
  final MouseCursor? mouseCursor;

  const DemoReadonlyInput(
      {super.key,
      required this.labelText,
      required this.value,
      this.onTap,
      this.suffixIconData,
      this.mouseCursor});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
        decoration: InputDecoration(
          labelText: labelText,
          suffixIcon: Icon(
            suffixIconData,
          ),
        ),
        initialValue: value,
        readOnly: true,
        onTap: onTap,
        mouseCursor: mouseCursor);
  }
}
