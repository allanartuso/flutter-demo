import 'package:flutter/foundation.dart';

class DemoController<T> implements ValueListenable<T?> {
  final _valueNotifier = ValueNotifier<T?>(null);
  bool isDirty = false;
  String? errorText;

  @override
  T? get value => _valueNotifier.value;

  DemoController({T? initialValue}) {
    if (initialValue != null) {
      _valueNotifier.value = initialValue;
    }
  }

  void setError(String? error) {
    errorText = error;
  }

  void setInitialValue(T? value) => _valueNotifier.value = value;

  void updateValue(T? newValue) {
    markAsDirty();
    _valueNotifier.value = newValue;
  }

  void markAsDirty() {
    isDirty = true;
  }

  void dispose() => _valueNotifier.dispose();

  @override
  addListener(VoidCallback listener) => _valueNotifier.addListener(listener);
  @override
  removeListener(VoidCallback listener) =>
      _valueNotifier.removeListener(listener);
}
