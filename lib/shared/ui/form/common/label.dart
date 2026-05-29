import 'package:flutter/material.dart';

class DemoInputLabel extends StatelessWidget {
  final String labelText;

  const DemoInputLabel({
    super.key,
    required this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Text(
      labelText,
      textAlign: TextAlign.left,
      style: TextStyle(
        fontSize: theme.textTheme.labelLarge?.fontSize,
        color: colorScheme.onSurface,
      ),
    );
  }
}
