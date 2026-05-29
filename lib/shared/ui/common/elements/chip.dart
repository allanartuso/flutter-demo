import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/common/elements/row.dart';

class DemoChip extends StatelessWidget {
  final String label;
  final bool showDelete;
  final VoidCallback? onDeleted;
  final double padding;
  final height = 40.0;
  final double maxWidth = 240;

  const DemoChip({
    super.key,
    required this.label,
    this.showDelete = false,
    this.onDeleted,
    this.padding = 7.5,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: EdgeInsets.only(left: showDelete ? 16 : 12, right: 12),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(height),
      ),
      child: DemoRow(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        padding: EdgeInsets.only(top: padding, bottom: padding),
        childrenGap: 8,
        children: [
          Container(
            constraints: BoxConstraints(
              maxWidth: maxWidth,
              maxHeight: height,
            ),
            child: Text(
              label,
              style: TextStyle(
                color: colorScheme.onInverseSurface,
                fontSize: theme.textTheme.labelLarge?.fontSize,
                fontWeight: theme.textTheme.labelLarge?.fontWeight,
                height: 1.1,
              ),
            ),
          ),
          if (showDelete)
            GestureDetector(
              onTap: showDelete ? onDeleted : null,
              child: Icon(
                Icons.close,
                size: 16,
                color: colorScheme.onInverseSurface,
              ),
            ),
        ],
      ),
    );
  }
}
