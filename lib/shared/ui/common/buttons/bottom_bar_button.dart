import 'package:flutter/material.dart';

class DemoBottomButton extends StatelessWidget {
  final IconData icon;
  final void Function() onPressed;
  final Color? backgroundColor;
  final double height;
  final String? label;
  final BorderRadius? borderRadius;
  final int flex;
  final Color? textColor;
  final bool isActive;
  final Color? activeColor;

  const DemoBottomButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.backgroundColor,
    this.height = 70,
    this.label,
    this.borderRadius,
    this.flex = 1,
    this.textColor,
    this.isActive = false,
    this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final buttonActiveColor = activeColor ?? theme.colorScheme.secondary;
    final buttonTextColor =
        textColor ?? theme.colorScheme.onPrimaryFixedVariant;
    final buttonLabel = label;
    final buttonBackgroundColor = backgroundColor ?? theme.colorScheme.primary;

    return Flexible(
      flex: flex,
      fit: FlexFit.tight,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          height: height,
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            color: buttonBackgroundColor,
          ),
          clipBehavior: Clip.hardEdge,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(
                  icon,
                  color: isActive ? buttonActiveColor : buttonTextColor,
                  size: isActive ? 28 : 24,
                ),
                if (buttonLabel != null)
                  Text(
                    buttonLabel,
                    style: isActive
                        ? TextStyle(
                            color: buttonActiveColor,
                            decorationColor: buttonActiveColor,
                            fontWeight: isActive ? FontWeight.bold : null,
                          )
                        : TextStyle(color: buttonTextColor),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
