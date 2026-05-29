import 'package:flutter/material.dart';

class DemoTitle extends StatelessWidget {
  final String title;

  const DemoTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(title, style: Theme.of(context).textTheme.titleLarge);
  }
}
