import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/form/common/options.dart';
import 'package:flutter_application_1/shared/ui/form/common/select_input.dart';
import 'package:flutter_application_1/shared/ui/form/common/utils.dart';
import 'package:flutter_application_1/shared/ui/form/controller.dart';
import 'package:flutter_application_1/shared/ui/form/input.dart';
import 'package:flutter_application_1/shared/ui/common/dropdown_overlay.dart';

class DemoMultiSelectInput<T> extends StatefulWidget {
  final List<DemoSelectItem<T>> items;
  final Function(List<T>)? onSelected;
  final String labelText;
  final DemoController<List<T>> controller;
  final String? Function(List<T>?)? validator;
  final bool isReadonly;
  final bool isLoading;
  final bool showError;

  const DemoMultiSelectInput({
    super.key,
    required this.items,
    required this.labelText,
    this.onSelected,
    required this.controller,
    this.validator,
    this.isReadonly = false,
    this.isLoading = false,
    this.showError = false,
  });

  @override
  DemoMultiSelectInputState<T> createState() => DemoMultiSelectInputState<T>();
}

class DemoMultiSelectInputState<T> extends State<DemoMultiSelectInput<T>> {
  List<String> initialDisplayNames = [];
  List<DemoSelectItem<T>> currentItems = [];
  double? _optionsDropdownWidth;
  final double optionsHeight = 300;

  @override
  void initState() {
    super.initState();

    if (widget.items.isNotEmpty && widget.controller.value != null) {
      final List<DemoSelectItem<T>> items = widget.items
          .cast<DemoSelectItem<T>>()
          .where((element) => widget.controller.value!.contains(element.value))
          .toList();

      initialDisplayNames = items.map((e) => e.displayName).toList();
      currentItems = items;
    }
  }

  @override
  Widget build(BuildContext context) {
    String labelTextWithAsterisk = isRequiredControl(widget.validator)
        ? '${widget.labelText}*'
        : widget.labelText;

    return DemoFormField<List<T>>(
        controller: widget.controller,
        validator: widget.validator,
        builder: (FormFieldState<List<T>> state) {
          return DropdownOverlay(
            overlayContext: context,
            contentHeight: optionsHeight,
            onClickOutside: (overlayController) {
              overlayController.hide();
            },
            options: (overlayContext, overlayController) => DemoSelectOptions(
              items: widget.items,
              onSelected: (item) =>
                  _onSelect(state, item, overlayController, true),
              width: _optionsDropdownWidth,
              height: optionsHeight,
            ),
            dropdownWidget: (overlayContext, overlayController) =>
                SelectInput<T>(
              labelText: labelTextWithAsterisk,
              errorText: state.hasInteractedByUser || widget.showError
                  ? widget.controller.errorText
                  : null,
              onTap: () {
                setState(() {
                  _optionsDropdownWidth = overlayContext.size?.width;
                });
                overlayController.show();
              },
              isReadonly: widget.isReadonly,
              initialItems: currentItems,
              onDeleted: (item) {
                setState(() {
                  _onSelect(state, item, overlayController, false);
                });
              },
            ),
          );
        });
  }

  void _onSelect(FormFieldState<List<T>> state, DemoSelectItem<T> item,
      OverlayPortalController overlayController, bool select) {
    setState(() {
      if (select) {
        currentItems.add(item);
      } else {
        currentItems =
            currentItems.where((currentItem) => currentItem != item).toList();
      }
    });
    final currentValues = currentItems.map((item) => item.value).toList();
    widget.onSelected?.call(currentValues);
    widget.controller.updateValue(currentValues);
    overlayController.hide();
    state.didChange(currentValues);
  }
}
