import 'package:signals/signals.dart';

final counter = signal(0);

void increment() {
  counter.value++;
}

void decrement() {
  counter.value--;
}
