import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/common/click_outside_detector.dart';

class DropdownOverlay extends StatefulWidget {
  final Widget Function(
      BuildContext context, OverlayPortalController controller) dropdownWidget;
  final Widget Function(
      BuildContext context, OverlayPortalController controller) options;
  final Function(OverlayPortalController controller)? onClickOutside;
  final BuildContext overlayContext;
  final double contentHeight;

  const DropdownOverlay({
    super.key,
    required this.dropdownWidget,
    required this.options,
    required this.overlayContext,
    required this.contentHeight,
    this.onClickOutside,
  });

  @override
  DropdownOverlayState createState() => DropdownOverlayState();
}

class DropdownOverlayState extends State<DropdownOverlay> {
  final OverlayPortalController overlayController = OverlayPortalController();
  final _link = LayerLink();

  @override
  Widget build(BuildContext context) {
    final double bottomMargin = 100;

    return CompositedTransformTarget(
      link: _link,
      child: OverlayPortal(
        controller: overlayController,
        overlayChildBuilder: (BuildContext context) {
          final RenderBox renderBox =
              widget.overlayContext.findRenderObject() as RenderBox;
          final Offset offset = renderBox.localToGlobal(Offset.zero);
          final distanceFromTop = offset.dy;
          final distanceFromBottom = MediaQuery.of(context).size.height -
              distanceFromTop -
              renderBox.size.height;

          return ClickOutsideDetector(
            onClickOutside: () =>
                widget.onClickOutside?.call(overlayController),
            child: CompositedTransformFollower(
              link: _link,
              offset: distanceFromBottom < (widget.contentHeight + bottomMargin)
                  ? Offset(0, -widget.contentHeight)
                  : Offset(0, 0),
              targetAnchor:
                  distanceFromBottom < (widget.contentHeight + bottomMargin)
                      ? Alignment.topLeft
                      : Alignment.bottomLeft,
              child: Align(
                alignment: AlignmentDirectional.topStart,
                child: widget.options(context, overlayController),
              ),
            ),
          );
        },
        child: widget.dropdownWidget(context, overlayController),
      ),
    );
  }
}
