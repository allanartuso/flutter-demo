import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/form/common/utils.dart';

class DemoTextFormField extends StatelessWidget {
  final TextEditingController? controller;
  final String labelText;
  final String? initialValue;
  final String? errorText;
  final Function(String)? onChanged;
  final Function()? onTap;
  final bool isReadonly;
  final String? Function(String?)? validator;
  final IconData? suffixIconData;
  final MouseCursor? mouseCursor;
  final bool isRequired;
  final bool obscureText;
  final bool showError;

  const DemoTextFormField({
    super.key,
    this.controller,
    required this.labelText,
    this.initialValue,
    this.onChanged,
    this.onTap,
    this.isReadonly = false,
    this.errorText,
    this.validator,
    this.isRequired = false,
    this.obscureText = false,
    this.showError = false,
    this.suffixIconData,
    this.mouseCursor,
  });

  @override
  Widget build(BuildContext context) {
    String labelTextWithAsterisk =
        isRequiredControl(validator) ? '$labelText*' : labelText;

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return TextFormField(
      controller: controller,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      initialValue: initialValue,
      decoration: InputDecoration(
        labelText: labelTextWithAsterisk,
        labelStyle: TextStyle(
          fontSize: theme.textTheme.labelLarge?.fontSize,
          color: colorScheme.onSurface,
        ),
        errorText: errorText,
        suffixIcon: Icon(
          suffixIconData,
        ),
      ),
      onChanged: onChanged,
      validator: validator,
      onTap: onTap,
      readOnly: isReadonly,
      mouseCursor: mouseCursor,
      obscureText: obscureText,
    );
  }
}
