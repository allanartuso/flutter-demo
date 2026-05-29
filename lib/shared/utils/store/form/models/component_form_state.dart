import 'package:signals/signals.dart';

class ComponentFormState<T> {
  Signal<T?> formValue = Signal(null);
  Signal<bool> formIsValid = Signal(false);
  Signal<bool> showError = Signal(false);

  ComponentFormState()
      : formValue = Signal(null),
        showError = Signal(false),
        formIsValid = Signal(false);
}
