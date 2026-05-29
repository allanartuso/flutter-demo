import 'package:signals/signals.dart';

abstract class FormState<T> {
  final Signal<T?> resource;
  final Signal<bool> isLoading;
  final Signal<String> error;

  FormState({
    String initialError = '',
    bool initialIsLoading = false,
  })  : resource = Signal(null),
        error = Signal(initialError),
        isLoading = Signal(initialIsLoading);

  void reset() {
    batch(() {
      error.value = '';
      isLoading.value = false;
      resource.value = null;
    });
  }

  void onSuccess(T? data) {
    batch(() {
      error.value = '';
      isLoading.value = false;
      resource.value = data;
    });
  }

  void onFailed(String errorMessage) {
    batch(() {
      isLoading.value = false;
      resource.value = null;
      error.value = errorMessage;
    });
  }

  void onLoading() {
    batch(() {
      error.value = '';
      isLoading.value = true;
    });
  }
}
