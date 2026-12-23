part of 'trips_cubit.dart';

enum TripStep {
  initialMap,
  selectingBus,
  confirmBus,
  busComing,
  areYouIn,
  onTrip,
  areYouOff,
  thankYou,
}

@immutable
sealed class TripsState {
  final TripStep step;
  final int selectedBusIndex;

  const TripsState({
    this.step = TripStep.initialMap,
    this.selectedBusIndex = 1,
  });
}

final class TripsInitial extends TripsState {
  const TripsInitial({
    super.step = TripStep.initialMap,
    super.selectedBusIndex = 1,
  });
}

final class TripsStepUpdated extends TripsState {
  const TripsStepUpdated({
    required super.step,
    required super.selectedBusIndex,
  });
}