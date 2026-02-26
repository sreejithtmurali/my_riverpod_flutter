import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_riverpod_flutter/state/counterState.dart';
import 'package:flutter_riverpod/legacy.dart';

class CounterStateNotifier extends StateNotifier<CounterState> {
  CounterStateNotifier() : super(CounterState(count: 0));

  void increment() {
    state = state.copyWith(count2: state.count + 1);
  }

  void decrement() {
    state = state.copyWith(count2: state.count - 1);
  }
}

final counterProvider =
    StateNotifierProvider<CounterStateNotifier, CounterState>(
      (ref) => CounterStateNotifier(),
    );
