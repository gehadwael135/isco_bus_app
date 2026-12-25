part of 'supervisor_cubit.dart';

@immutable
sealed class SupervisorState {
  final int scanned;
  const SupervisorState({this.scanned = 0});
}

final class SupervisorInitial extends SupervisorState {
  const SupervisorInitial({super.scanned});
}
