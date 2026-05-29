import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/common/elements/row.dart';
import 'package:flutter_application_1/shared/ui/form/common/label.dart';
import 'package:flutter_application_1/shared/ui/form/common/options.dart';
import 'package:flutter_application_1/shared/ui/form/common/utils.dart';
import 'package:flutter_application_1/shared/ui/form/controller.dart';
import 'package:flutter_application_1/shared/ui/form/debouncer.dart';
import 'package:flutter_application_1/shared/ui/form/input.dart';
import 'package:flutter_application_1/shared/ui/common/dropdown_overlay.dart';

class DemoAutocompleteInput<T> extends StatefulWidget {
  final List<DemoSelectItem<T>> items;
  final Function(String?) onSearch;
  final Function(DemoSelectItem<T>?)? onSelected;
  final String labelText;
  final DemoController<T> controller;
  final String? Function(T?)? validator;
  final bool isReadonly;
  final bool isLoading;
  final bool showError;

  const DemoAutocompleteInput({
    super.key,
    required this.items,
    required this.onSearch,
    required this.labelText,
    this.onSelected,
    required this.controller,
    this.validator,
    this.isReadonly = false,
    this.isLoading = false,
    this.showError = false,
  });

  @override
  DemoAutocompleteInputState<T> createState() =>
      DemoAutocompleteInputState<T>();
}

class DemoAutocompleteInputState<T> extends State<DemoAutocompleteInput<T>> {
  final StreamController<bool> _streamController = StreamController.broadcast();

  String? initialValue;
  double? _buttonWidth;
  final double optionsHeight = 300;

  @override
  void initState() {
    super.initState();
    _init();
    setInitialValue();
  }

  @override
  void dispose() {
    super.dispose();
    _streamController.close();
  }

  void _init() {
    _streamController.add(widget.isLoading);
  }

  void setInitialValue() {
    if (widget.items.isNotEmpty && widget.controller.value != null) {
      final DemoSelectItem<T>? element =
          widget.items.cast<DemoSelectItem<T>?>().firstWhere(
                (element) => element?.value == widget.controller.value,
                orElse: () => null,
              );

      initialValue = element?.displayName;
    }
  }

  @override
  void didUpdateWidget(covariant DemoAutocompleteInput<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    _init();
  }

  @override
  Widget build(BuildContext context) {
    setInitialValue();

    return DemoFormField<T>(
        controller: widget.controller,
        validator: widget.validator,
        builder: (FormFieldState<T> state) {
          return DropdownOverlay(
            overlayContext: context,
            contentHeight: optionsHeight,
            onClickOutside: (overlayController) {
              overlayController.hide();
              state.didChange(widget.controller.value);
            },
            options: (overlayContext, overlayController) => AutocompleteOptions(
              items: widget.items,
              streamController: _streamController,
              onSelected: (item) => _onSelect(state, item, overlayController),
              width: _buttonWidth,
              optionsHeight: optionsHeight,
              isLoading: widget.isLoading,
            ),
            dropdownWidget: (overlayContext, overlayController) =>
                AutocompleteSearchInput(
              onSearch: (value) {
                _buttonWidth = context.size?.width;
                overlayController.show();
                widget.onSearch(value);
              },
              labelText: widget.labelText,
              errorText: state.hasInteractedByUser || widget.showError
                  ? widget.controller.errorText
                  : null,
              validator: widget.validator,
              isReadonly: widget.isReadonly,
              initialValue: initialValue,
              isLoading: widget.isLoading,
              onDeleted: () {
                _onSelect(state, null, overlayController);
              },
            ),
          );
        });
  }

  void _onSelect(FormFieldState<T> state, DemoSelectItem<T>? item,
      OverlayPortalController overlayController) {
    setState(() {
      initialValue = item?.displayName;
    });
    widget.onSelected?.call(item);
    widget.controller.updateValue(item?.value);
    overlayController.hide();
    state.didChange(item?.value);
  }
}

class AutocompleteSearchInput<T> extends StatelessWidget {
  final Function(String?) onSearch;
  final bool isReadonly;
  final bool isLoading;
  final String? initialValue;
  final void Function()? onDeleted;
  final String labelText;
  final String? errorText;
  final String? Function(T?)? validator;

  const AutocompleteSearchInput({
    super.key,
    required this.onSearch,
    required this.labelText,
    this.validator,
    this.isReadonly = false,
    this.isLoading = false,
    this.initialValue,
    this.onDeleted,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    Debouncer<T?> debouncer = Debouncer<T?>();
    String labelTextWithAsterisk =
        isRequiredControl(validator) ? '$labelText*' : labelText;

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (isReadonly) {
      return getChip(
        false,
      );
    }

    return Column(
      children: [
        initialValue != null
            ? getChip(
                true,
              )
            : TextField(
                decoration: InputDecoration(
                  labelText: labelTextWithAsterisk,
                  errorText: errorText,
                  suffix: isLoading
                      ? SizedBox(
                          width: 20.0,
                          height: 20.0,
                          child: CircularProgressIndicator(),
                        )
                      : null,
                  labelStyle: TextStyle(
                    fontSize: theme.textTheme.labelLarge?.fontSize,
                    color: colorScheme.onSurface,
                  ),
                ),
                onChanged: (text) {
                  debouncer.call(500, () {
                    if (text.length < 3) return;
                    onSearch(text);
                  });
                },
              ),
        //
      ],
    );
  }

  Widget getChip(
    bool showDelete,
  ) {
    return DemoRow(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        DemoInputLabel(labelText: labelText),
        DemoSelectedOptions(
          initialValue: initialValue,
          showDelete: showDelete,
          onDeleted: onDeleted,
        )
      ],
    );
  }
}

class AutocompleteOptions<T> extends StatelessWidget {
  final List<DemoSelectItem<T>> items;
  final Function(DemoSelectItem<T>?) onSelected;
  final double? width;
  final StreamController<bool> streamController;
  final double optionsHeight;
  final bool isLoading;

  const AutocompleteOptions({
    super.key,
    required this.items,
    required this.onSelected,
    required this.streamController,
    required this.optionsHeight,
    required this.isLoading,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: streamController.stream,
        builder: (context, snapshot) {
          if (isLoading) {
            return Container();
          }
          return DemoSelectOptions(
            items: items,
            onSelected: onSelected,
            width: width,
            height: optionsHeight,
          );
        });
  }
}
