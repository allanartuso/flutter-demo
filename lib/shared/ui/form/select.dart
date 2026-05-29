import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/form/common/options.dart';
import 'package:flutter_application_1/shared/ui/form/common/select_input.dart';
import 'package:flutter_application_1/shared/ui/form/common/utils.dart';
import 'package:flutter_application_1/shared/ui/form/controller.dart';
import 'package:flutter_application_1/shared/ui/form/input.dart';
import 'package:flutter_application_1/shared/ui/common/dropdown_overlay.dart';

class DemoSelectInput<T> extends StatefulWidget {
  final List<DemoSelectItem<T>> items;
  final Function(DemoSelectItem<T>?)? onSelected;
  final String labelText;
  final DemoController<T> controller;
  final String? Function(T?)? validator;
  final bool isReadonly;
  final bool isLoading;
  final bool showError;

  const DemoSelectInput({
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
  DemoSelectInputState<T> createState() => DemoSelectInputState<T>();
}

class DemoSelectInputState<T> extends State<DemoSelectInput<T>> {
  String? initialValue;
  DemoSelectItem<T>? currentItem;
  double? _optionsDropdownWidth;
  final double optionsHeight = 300;

  @override
  void initState() {
    super.initState();

    if (widget.items.isNotEmpty && widget.controller.value != null) {
      final DemoSelectItem<T>? element =
          widget.items.cast<DemoSelectItem<T>?>().firstWhere(
                (element) => element?.value == widget.controller.value,
                orElse: () => null,
              );

      initialValue = element?.displayName;
      currentItem = element;
    }
  }

  @override
  Widget build(BuildContext context) {
    String labelTextWithAsterisk = isRequiredControl(widget.validator)
        ? '${widget.labelText}*'
        : widget.labelText;

    return DemoFormField<T>(
        controller: widget.controller,
        validator: widget.validator,
        builder: (FormFieldState<T> state) {
          return DropdownOverlay(
            onClickOutside: (overlayController) {
              _onSelect(state, currentItem, overlayController);
            },
            overlayContext: context,
            contentHeight: optionsHeight,
            options: (overlayContext, overlayController) => DemoSelectOptions(
              items: widget.items,
              onSelected: (item) => _onSelect(state, item, overlayController),
              width: _optionsDropdownWidth,
              height: optionsHeight,
            ),
            dropdownWidget: (overlayContext, overlayController) => SelectInput(
              onTap: () {
                setState(() {
                  _optionsDropdownWidth = overlayContext.size?.width;
                });
                overlayController.show();
              },
              labelText: labelTextWithAsterisk,
              errorText: state.hasInteractedByUser || widget.showError
                  ? widget.controller.errorText
                  : null,
              isReadonly: widget.isReadonly,
              initialItems: currentItem != null ? [currentItem!] : [],
              onDeleted: (item) {
                setState(() {
                  initialValue = null;
                  _onSelect(state, null, overlayController);
                });
              },
            ),
          );
        });
  }

  void _onSelect(FormFieldState<T> state, DemoSelectItem<T>? item,
      OverlayPortalController overlayController) {
    setState(() {
      currentItem = item;
    });
    widget.onSelected?.call(item);
    widget.controller.updateValue(item?.value);
    overlayController.hide();
    state.didChange(item?.value);
  }
}
