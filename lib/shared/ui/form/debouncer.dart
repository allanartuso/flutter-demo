import 'dart:async';

class Debouncer<T> {
  Timer? _timer;

  Debouncer();

  void call(int debounceTime, Function() listener) {
    _cancelTimer();
    _timer = Timer(Duration(milliseconds: debounceTime), () {
      listener();
    });
  }

  void _cancelTimer() {
    _timer?.cancel();
    _timer = null;
  }
}
