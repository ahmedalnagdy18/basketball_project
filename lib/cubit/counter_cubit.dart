import 'package:bloc/bloc.dart';

part 'counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterInitial(0, 0));

  void teamA({required int points}) {
    emit(
      CounterTeamA(
        state.counterTeamA + points,
        state.counterTeamB,
      ),
    );
  }

  void teamB({required int points}) {
    emit(
      CounterTeamA(
        state.counterTeamA,
        state.counterTeamB + points,
      ),
    );
  }

  void reset() {
    emit(CounterInitial(0, 0));
  }
}
