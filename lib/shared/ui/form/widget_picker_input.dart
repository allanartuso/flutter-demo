import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/common/elements/chip.dart';
import 'package:flutter_application_1/shared/ui/dialog/dialog.dart';
import 'package:flutter_application_1/shared/ui/dialog/picker.model.dart';
import 'package:flutter_application_1/shared/ui/form/common/picker_input.dart';
import 'package:flutter_application_1/shared/ui/form/common/utils.dart';
import 'package:flutter_application_1/shared/ui/form/controller.dart';
import 'package:flutter_application_1/shared/ui/form/input.dart';

class DemoWidgetPickerInput<T> extends StatefulWidget {
  final DemoController<T> controller;
  final String labelText;
  final String? initialChipLabel;
  final String? errorText;
  final Function(String)? onChanged;
  final String? Function(T?)? validator;
  final PickerAfterClosedResult<T> Function(T)? afterClosed;
  final Widget picker;
  final Function()? beforeOpened;
  final bool showCloseButton;
  final bool isReadonly;
  final bool showError;
  final bool fullscreen;
  final bool displaySelection;

  const DemoWidgetPickerInput({
    super.key,
    required this.controller,
    required this.labelText,
    required this.picker,
    this.onChanged,
    this.afterClosed,
    this.errorText,
    this.validator,
    this.beforeOpened,
    this.initialChipLabel,
    this.showCloseButton = true,
    this.isReadonly = false,
    this.showError = false,
    this.fullscreen = true,
    this.displaySelection = true,
  });

  @override
  State<DemoWidgetPickerInput<T>> createState() =>
      _DemoWidgetPickerInputState<T>();
}

class _DemoWidgetPickerInputState<T> extends State<DemoWidgetPickerInput<T>> {
  String? chipLabel;

  @override
  Widget build(BuildContext context) {
    String labelTextWithAsterisk = isRequiredControl(widget.validator)
        ? '${widget.labelText}*'
        : widget.labelText;

    chipLabel = widget.controller.isDirty ? chipLabel : widget.initialChipLabel;

    return DemoFormField<T>(
        controller: widget.controller,
        validator: widget.validator,
        builder: (FormFieldState<T> state) {
          return PickerInput(
            isReadonly: widget.isReadonly,
            errorText: state.hasInteractedByUser || widget.showError
                ? widget.controller.errorText ?? widget.errorText
                : null,
            labelText: labelTextWithAsterisk,
            onTap: () async {
              if (widget.isReadonly) {
                return;
              }
              widget.beforeOpened?.call();
              final selected = await showWidgetPicker<T>(
                context: context,
                widget: widget.picker,
                showCloseButton: widget.showCloseButton,
                fullscreen: widget.fullscreen,
              );
              widget.controller
                  .updateValue(selected ?? widget.controller.value);
              widget.controller.isDirty = true;
              state.didChange(widget.controller.value);

              if (selected == null) {
                return;
              }

              if (widget.afterClosed != null) {
                final result = widget.afterClosed!(selected);
                setState(() {
                  chipLabel = result.text;
                });
                return;
              }
            },
            valueWidget: [
              if (chipLabel != null && widget.displaySelection)
                DemoChip(
                  label: chipLabel!,
                  showDelete: true,
                  onDeleted: () {
                    widget.controller.updateValue(null);
                    widget.controller.isDirty = true;
                    state.didChange(null);
                    setState(() {
                      chipLabel = null;
                    });
                  },
                ),
            ],
          );
        });
  }
}

Future<T?> showWidgetPicker<T>({
  required BuildContext context,
  required Widget widget,
  bool showCloseButton = true,
  bool fullscreen = true,
}) async {
  final T? selected = await showDialog<T>(
    context: context,
    barrierDismissible: true,
    useRootNavigator: true,
    builder: (BuildContext context) {
      return DialogWidget(
        widget: widget,
        showCloseButton: showCloseButton,
        fullscreen: fullscreen,
      );
    },
  );

  if (selected == null) return null;

  return selected;
}
