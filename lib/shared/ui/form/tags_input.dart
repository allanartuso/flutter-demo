import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/common/elements/chip.dart';
import 'package:flutter_application_1/shared/ui/common/elements/column.dart';
import 'package:flutter_application_1/shared/ui/form/controller.dart';
import 'package:flutter_application_1/shared/ui/form/input.dart';

class DemoTagsInput extends StatefulWidget {
  final DemoController<List<String>>? controller;
  final List<String>? initialValue;
  final String? Function(List<String>?)? validator;
  final String? labelText;
  final bool isReadonly;
  final bool showError;

  const DemoTagsInput({
    super.key,
    this.controller,
    this.initialValue,
    this.validator,
    this.labelText,
    this.isReadonly = false,
    this.showError = false,
  });

  @override
  State<DemoTagsInput> createState() => _DemoTagsInputState();
}

class _DemoTagsInputState extends State<DemoTagsInput> {
  final TextEditingController _tagController = TextEditingController();

  Widget _buildInput(FormFieldState<List<String>>? state) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return TextFormField(
      controller: _tagController,
      decoration: InputDecoration(
        labelText: widget.labelText,
        // errorText: state.hasInteractedByUser || widget.showError
        //       ? widget.controller.errorText
        //       : null,
        labelStyle: TextStyle(
          fontSize: theme.textTheme.labelLarge?.fontSize,
          color: colorScheme.onSurface,
        ),
        suffixIcon: IconButton(
          icon: const Icon(Icons.add),
          onPressed: () {
            if (_tagController.text.isEmpty) return;

            setState(() {
              widget.controller?.updateValue(
                  [...widget.controller?.value ?? [], _tagController.text]);
            });
            _tagController.clear();
            state?.didChange(widget.controller?.value);
          },
        ),
      ),
    );
  }

  Widget _buildTags(FormFieldState<List<String>>? state) {
    return Wrap(
      spacing: 12,
      runSpacing: 4,
      children: [
        ...(widget.controller?.value ?? widget.initialValue ?? []).map(
          (tag) => DemoChip(
              label: tag,
              showDelete: !widget.isReadonly,
              onDeleted: () {
                setState(() {
                  widget.controller?.value?.remove(tag);
                });
                state?.didChange(widget.controller?.value);
              }),
        ),
      ],
    );
  }

  Widget _buildForm() {
    return DemoFormField<List<String>>(
        controller: widget.controller,
        validator: widget.validator,
        mainAxisSize: MainAxisSize.min,
        builder: (FormFieldState<List<String>> state) {
          return DemoColumn(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!widget.isReadonly) _buildInput(state),
              _buildTags(state),
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return _buildForm();
  }
}
