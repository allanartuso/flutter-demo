import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/form/common/utils.dart';

class DemoTextAreaFormField extends StatelessWidget {
  final TextEditingController? controller;
  final String labelText;
  final String? initialValue;
  final String? errorText;
  final Function(String)? onChanged;
  final Function()? onTap;
  final bool isReadonly;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final MouseCursor? mouseCursor;
  final bool isRequired;
  final bool obscureText;
  final bool showError;

  const DemoTextAreaFormField({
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
    this.suffixIcon,
    this.mouseCursor,
  });

  @override
  Widget build(BuildContext context) {
    String labelTextWithAsterisk =
        isRequiredControl(validator) ? '$labelText*' : labelText;

    return TextFormField(
      minLines: 1,
      maxLines: 10,
      controller: controller,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      initialValue: initialValue,
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        labelText: labelTextWithAsterisk,
        errorText: errorText,
        suffixIcon: suffixIcon,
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
