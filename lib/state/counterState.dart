class CounterState{
  int count;

  CounterState({required this.count});
  CounterState copyWith({int? count2}){
    return CounterState(count: count2 ?? this.count);
  }
}