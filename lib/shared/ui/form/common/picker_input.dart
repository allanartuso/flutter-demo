import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/common/elements/row.dart';
import 'package:flutter_application_1/shared/ui/form/common/label.dart';

class PickerInput extends StatelessWidget {
  final Function() onTap;
  final bool isReadonly;
  final String labelText;
  final String? errorText;
  final size = 32.0;
  final Iterable<Widget> valueWidget;

  const PickerInput({
    super.key,
    required this.onTap,
    required this.labelText,
    required this.valueWidget,
    this.isReadonly = false,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
        constraints: BoxConstraints(minHeight: size + 24),
        child: DemoRow(childrenGap: 8, children: [
          if (!isReadonly)
            OutlinedButton(
              onPressed: onTap,
              child: Text(labelText),
            ),
          if (isReadonly) DemoInputLabel(labelText: labelText),
          Expanded(
            child: Wrap(
              spacing: 4,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              alignment: WrapAlignment.start,
              runAlignment: WrapAlignment.center,
              children: [
                ...valueWidget,
                if (errorText != null)
                  Text(
                    errorText!,
                    style: TextStyle(color: colorScheme.error),
                  ),
              ],
            ),
          )
        ]));
  }
}
