part of 'supervisor_cubit.dart';

enum ScanResult { accepted, rejected, invalid, alreadyScanned, notSubscribed }

@immutable
sealed class SupervisorState {
  final int scanned;
  const SupervisorState({this.scanned = 0});
}

final class SupervisorInitial extends SupervisorState {
  const SupervisorInitial({super.scanned});
}

final class SupervisorReady extends SupervisorState {
  final ScanResult? result;
  const SupervisorReady({this.result, super.scanned});
}

final class SupervisorReviewing extends SupervisorState {
  final Passenger passenger;
  const SupervisorReviewing({required this.passenger, super.scanned});
}
