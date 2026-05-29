import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/form/controller.dart';
import 'package:flutter_application_1/shared/ui/form/input.dart';

class DemoRangeSlider extends StatefulWidget {
  final DemoController<RangeValues> controller;
  final String? Function(RangeValues?)? validator;
  final String? labelText;
  final int min;
  final int max;

  DemoRangeSlider({
    super.key,
    required this.controller,
    this.validator,
    this.labelText,
    this.min = 18,
    this.max = 80,
  }) {
    if (controller.value == null) {
      controller.updateValue(RangeValues(min.toDouble(), max.toDouble()));
    }
  }

  @override
  State<DemoRangeSlider> createState() => _DemoRangeSliderState();
}

class _DemoRangeSliderState extends State<DemoRangeSlider> {
  double _startValue = 0;
  double _endValue = 0;

  @override
  void initState() {
    super.initState();
    _startValue = widget.controller.value?.start ?? widget.min.toDouble();
    _endValue = widget.controller.value?.end ?? widget.max.toDouble();
  }

  @override
  Widget build(BuildContext context) {
    return DemoFormField<RangeValues>(
      labelText: widget.labelText,
      controller: widget.controller,
      validator: widget.validator,
      builder: (FormFieldState<RangeValues> state) {
        return RangeSlider(
          min: widget.min.toDouble(),
          max: widget.max.toDouble(),
          divisions: widget.max - widget.min,
          labels: RangeLabels(
            _startValue.toInt().toString(),
            _endValue.toInt().toString(),
          ),
          values: RangeValues(_startValue, _endValue),
          onChanged: (RangeValues values) {
            setState(() {
              _startValue = values.start;
              _endValue = values.end;
            });
            widget.controller.updateValue(values);
            state.didChange(values);
          },
        );
      },
    );
  }
}
