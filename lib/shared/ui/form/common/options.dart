import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/common/const.dart';
import 'package:flutter_application_1/shared/ui/common/elements/chip.dart';
import 'package:flutter_application_1/shared/ui/common/elements/column.dart';

class DemoSelectItem<T> {
  final String displayName;
  final T value;

  DemoSelectItem({required this.displayName, required this.value});
}

class DemoSelectOptions<T> extends StatelessWidget {
  final List<DemoSelectItem<T>> items;
  final Function(DemoSelectItem<T>) onSelected;
  final double? width;
  final double height;

  const DemoSelectOptions({
    super.key,
    required this.items,
    required this.onSelected,
    required this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final windowWidth = MediaQuery.of(context).size.width;
    return Container(
      height: height,
      width: width ?? windowWidth,
      decoration: ShapeDecoration(
        color: theme.colorScheme.surfaceContainerHigh,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(BORDER_RADIUS),
          side: BorderSide(
            width: 1,
            color: theme.colorScheme.outlineVariant,
          ),
        ),
      ),
      child: options(onTap: onSelected),
    );
  }

  Widget options({required void Function(DemoSelectItem<T> item) onTap}) {
    return SingleChildScrollView(
      child: DemoColumn(
        mainAxisSize: MainAxisSize.min,
        childrenGap: 0,
        children: items.map((item) {
          return ListTile(
            title: Text(item.displayName),
            onTap: () => onTap(item),
          );
        }).toList(),
      ),
    );
  }
}

class DemoSelectedOptions extends StatelessWidget {
  final String? initialValue;
  final bool showDelete;
  final void Function()? onDeleted;

  const DemoSelectedOptions({
    super.key,
    required this.initialValue,
    required this.showDelete,
    this.onDeleted,
  });

  @override
  Widget build(BuildContext context) {
    return DemoChip(
      label: initialValue ?? '',
      showDelete: showDelete,
      onDeleted: showDelete
          ? () {
              onDeleted?.call();
            }
          : null,
    );
  }
}
