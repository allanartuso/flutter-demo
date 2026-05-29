import 'package:flutter/material.dart';

class ClickableAvatar extends StatelessWidget {
  final String imageUrl;
  final double radius;
  final VoidCallback onTap;
  final bool addBorder;

  const ClickableAvatar({
    super.key,
    required this.imageUrl,
    required this.radius,
    required this.onTap,
    this.addBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: addBorder
              ? Border.all(width: 2, color: colorScheme.secondary)
              : null,
        ),
        child: CircleAvatar(
          radius: radius,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(radius),
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
