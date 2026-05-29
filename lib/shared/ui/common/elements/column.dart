import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/layout/gap.dart';

class DemoColumn extends StatelessWidget {
  final List<Widget> children;
  final double childrenGap;
  final EdgeInsets padding;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisAlignment mainAxisAlignment;
  final MainAxisSize mainAxisSize;

  const DemoColumn({
    super.key,
    required this.children,
    this.childrenGap = 12,
    this.padding = const EdgeInsets.all(0),
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.mainAxisSize = MainAxisSize.max,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: crossAxisAlignment,
        mainAxisAlignment: mainAxisAlignment,
        mainAxisSize: mainAxisSize,
        children: gap(
          children,
          gap: childrenGap,
        ),
      ),
    );
  }
}
