import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/form/common/options.dart';
import 'package:flutter_application_1/shared/ui/form/common/picker_input.dart';

class SelectInput<T> extends StatelessWidget {
  final Function() onTap;
  final bool isReadonly;
  final List<DemoSelectItem<T>>? initialItems;
  final void Function(DemoSelectItem<T>)? onDeleted;
  final String labelText;
  final String? errorText;
  final size = 32.0;

  const SelectInput({
    super.key,
    required this.onTap,
    required this.labelText,
    this.isReadonly = false,
    this.initialItems,
    this.onDeleted,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return PickerInput(
      isReadonly: isReadonly,
      errorText: errorText,
      labelText: labelText,
      onTap: onTap,
      valueWidget: (initialItems ?? []).map((item) => DemoSelectedOptions(
            initialValue: item.displayName,
            showDelete: !isReadonly,
            onDeleted: () => onDeleted?.call(item),
          )),
    );
  }
}
