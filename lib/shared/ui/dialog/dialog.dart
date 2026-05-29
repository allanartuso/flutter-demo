import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/common/const.dart';

class DialogWidget extends StatelessWidget {
  final Widget widget;
  final bool showCloseButton;
  final bool fullscreen;
  final double borderRadius = BORDER_RADIUS;

  const DialogWidget({
    super.key,
    required this.widget,
    this.showCloseButton = true,
    this.fullscreen = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!fullscreen) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        clipBehavior: Clip.hardEdge,
        child: _content(context),
      );
    }

    return Dialog.fullscreen(
      child: _content(context),
    );
  }

  Widget _content(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showCloseButton)
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8.0, right: 8.0),
                child: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              )
            ],
          ),
        Expanded(
          child: Container(
            child: widget,
          ),
        ),
      ],
    );
  }
}
