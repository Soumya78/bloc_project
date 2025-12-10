import 'package:bloc/bloc.dart';
import 'package:simpleblocapp/features/counterapp/presentation/bloc/events/events.dart';
import 'package:simpleblocapp/features/counterapp/presentation/bloc/states/states.dart';

class Counterbloc extends Bloc<CounterEvent, CounterState> {
  Counterbloc() : super(const CounterState(0)) {
    on<IncrementEvent>((event, emit) => emit(CounterState(state.count + 1)));
    on<DecrementEvent>((event, emit) => emit(CounterState(state.count > 0 ? state.count - 1 : 0)));
  }
}