import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/common/elements/row.dart';
import 'package:flutter_application_1/shared/ui/form/common/label.dart';
import 'package:flutter_application_1/shared/ui/form/controller.dart';
import 'package:flutter_application_1/shared/ui/form/input.dart';

class DemoSwitchButton extends StatefulWidget {
  final DemoController<bool> controller;
  final String? Function(bool?)? validator;
  final String labelText;

  const DemoSwitchButton({
    super.key,
    required this.controller,
    required this.labelText,
    this.validator,
  });

  @override
  State<DemoSwitchButton> createState() => _DemoSwitchButtonState();
}

class _DemoSwitchButtonState extends State<DemoSwitchButton> {
  @override
  Widget build(BuildContext context) {
    return DemoFormField<bool>(
        controller: widget.controller,
        validator: widget.validator,
        builder: (FormFieldState<bool> state) {
          return DemoRow(
            children: [
              DemoInputLabel(labelText: widget.labelText),
              Switch(
                value: widget.controller.value ?? false,
                onChanged: (value) {
                  widget.controller.updateValue(value);
                  state.didChange(value);
                },
              )
            ],
          );
        });
  }
}
