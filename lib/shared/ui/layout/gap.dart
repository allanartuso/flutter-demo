import 'package:flutter/material.dart';

List<Widget> gap(Iterable<Widget> children, {double gap = 24}) => children
    .expand((item) sync* {
      yield SizedBox(
        height: gap,
        width: gap,
      );
      yield item;
    })
    .skip(1)
    .toList();
