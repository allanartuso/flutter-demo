import 'package:flutter/material.dart';

class ClickOutsideDetector extends StatefulWidget {
  final Widget child;
  final Function? onClickOutside;

  const ClickOutsideDetector(
      {super.key, required this.child, this.onClickOutside});

  @override
  ClickOutsideDetectorState createState() => ClickOutsideDetectorState();
}

class ClickOutsideDetectorState extends State<ClickOutsideDetector> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 0,
          top: 0,
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              widget.onClickOutside?.call();
            },
            child: Container(
              color: Colors.transparent,
            ),
          ),
        ),
        widget.child,
      ],
    );
  }
}
