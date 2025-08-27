import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti/feature/counter/cubit/counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterInitState(counter: 0));

  static CounterCubit get(context) => BlocProvider.of(context);

  increment() {
    emit(CounterincreamentState(counter: state.counter + 1));
  }

  decrement() {
    emit(CounterincreamentState(counter: state.counter - 1));
  }
}
