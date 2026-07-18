part of 'counter_cubit.dart';

sealed class CounterState {
  int counterTeamA;
  int counterTeamB;

  CounterState(this.counterTeamA, this.counterTeamB);
}

final class CounterInitial extends CounterState {
  CounterInitial(super.counterTeamA, super.counterTeamB);
}

class CounterTeamA extends CounterState {
  CounterTeamA(super.counterTeamA, super.counterTeamB);
}

class CounterTeamB extends CounterState {
  CounterTeamB(super.counterTeamA, super.counterTeamB);
}
