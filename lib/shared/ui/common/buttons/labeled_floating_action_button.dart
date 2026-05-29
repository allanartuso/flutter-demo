import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/common/const.dart';

class LabeledFloatingActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final double size;
  final EdgeInsetsGeometry padding;
  final List<BoxShadow>? boxShadow;

  const LabeledFloatingActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.size = 80,
    this.padding = const EdgeInsets.all(0),
    this.boxShadow = const [
      BoxShadow(
        color: Colors.black26,
        blurRadius: 8.0,
        offset: Offset(0, 2),
      ),
    ],
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: padding,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          width: size,
          height: size,
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: theme.colorScheme.secondary,
            boxShadow: boxShadow,
            borderRadius: BorderRadius.circular(BORDER_RADIUS),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: theme.colorScheme.onSecondary),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: theme.colorScheme.onSecondary,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
