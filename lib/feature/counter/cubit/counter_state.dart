abstract class CounterState {
  int counter;
  CounterState({required this.counter});
}

class CounterInitState extends CounterState {
  CounterInitState({required super.counter});
}

class CounterincreamentState extends CounterState {
  CounterincreamentState({required super.counter});
}

class CounterdecreamentState extends CounterState {
  CounterdecreamentState({required super.counter});
}
