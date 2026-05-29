import 'package:flutter/material.dart';

class DemoSpinner extends StatelessWidget {
  final double size;
  final bool useCircular;

  const DemoSpinner({super.key, this.size = 120, this.useCircular = false});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    if (useCircular) {
      return SizedBox(
        height: size,
        width: size,
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(
            colorScheme.onPrimaryContainer,
          ),
        ),
      );
    }

    return Center(
      child: Image.asset(
        'assets/spinner.gif',
        width: size,
        height: size,
      ),
    );
  }
}
