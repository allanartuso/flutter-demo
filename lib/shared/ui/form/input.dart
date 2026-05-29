import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/form/common/label.dart';
import 'package:flutter_application_1/shared/ui/form/controller.dart';

class DemoFormField<T> extends StatelessWidget {
  final Widget Function(FormFieldState<T>) builder;
  final DemoController<T>? controller;
  final String? Function(T?)? validator;
  final String? labelText;
  final MainAxisSize mainAxisSize;

  const DemoFormField({
    super.key,
    required this.builder,
    required this.controller,
    this.validator,
    this.labelText,
    this.mainAxisSize = MainAxisSize.max,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: mainAxisSize,
      children: [
        labelText != null && labelText!.isNotEmpty
            ? DemoInputLabel(labelText: labelText!)
            : const SizedBox.shrink(),
        FormField<T>(
          autovalidateMode: AutovalidateMode.always,
          initialValue: controller?.value,
          validator: (value) {
            if (validator != null) {
              final errorText = validator!(value);
              controller?.setError(errorText);
              return errorText;
            }

            return null;
          },
          builder: builder,
        )
      ],
    );
  }
}
