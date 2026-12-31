import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';

part 'trips_state.dart';

class TripsCubit extends Cubit<TripsState> {
  TripsCubit() : super(const TripsInitial());

  final List buses = const [
    {
      'name': 'Bus 1',
      'driver': 'Mohamed Ali',
      'code': '45',
      'image': 'assets/images/red_bus_rear.png',
    },
    {
      'name': 'Bus 2',
      'driver': 'Ahmed Wahdan',
      'code': '50',
      'image': 'assets/images/white_bus_rear_2.png',
    },
    {
      'name': 'Bus 3',
      'driver': 'Mahmoud Hassan',
      'code': '62',
      'image': 'assets/images/gold_bus_rear_2.png',
    },
    {
      'name': 'Bus 4',
      'driver': 'Kareem Adel',
      'code': '78',
      'image': 'assets/images/red_bus_rear.png',
    },
  ];

  String stationFor(AppLocalizations l10n) => l10n.elGhshamStreet;

  String destinationFor(AppLocalizations l10n) =>
      l10n.zagazigNationalUniversitySingle;

  String arrivalEtaFor(AppLocalizations l10n) => l10n.etaMinutes('5');

  String destinationEtaFor(AppLocalizations l10n) => l10n.etaMinutes('20');

  Map<String, String> busAt(AppLocalizations l10n, int index) {
    final raw = buses[index] as Map;
    return {
      'name': l10n.busN('${index + 1}'),
      'driver': raw['driver'] as String,
      'code': raw['code'] as String,
      'image': raw['image'] as String,
    };
  }

  List<Map<String, String>> busesFor(AppLocalizations l10n) => [
        for (var i = 0; i < buses.length; i++) busAt(l10n, i),
      ];

  void openSelectBusList() {
    emit(
      TripsStepUpdated(
        step: TripStep.selectingBus,
        selectedBusIndex: state.selectedBusIndex,
      ),
    );
  }

  void chooseBus(int index) {
    emit(
      TripsStepUpdated(
        step: state.step,
        selectedBusIndex: index,
      ),
    );
  }

  void goToConfirmBus() {
    emit(
      TripsStepUpdated(
        step: TripStep.confirmBus,
        selectedBusIndex: state.selectedBusIndex,
      ),
    );
  }

  void confirmBus() {
    emit(
      TripsStepUpdated(
        step: TripStep.busComing,
        selectedBusIndex: state.selectedBusIndex,
      ),
    );
  }

  void goToAreYouIn() {
    emit(
      TripsStepUpdated(
        step: TripStep.areYouIn,
        selectedBusIndex: state.selectedBusIndex,
      ),
    );
  }

  void confirmBoarded() {
    emit(
      TripsStepUpdated(
        step: TripStep.onTrip,
        selectedBusIndex: state.selectedBusIndex,
      ),
    );
  }

  void goToAreYouOff() {
    emit(
      TripsStepUpdated(
        step: TripStep.areYouOff,
        selectedBusIndex: state.selectedBusIndex,
      ),
    );
  }

  void confirmDroppedOff() {
    emit(
      TripsStepUpdated(
        step: TripStep.thankYou,
        selectedBusIndex: state.selectedBusIndex,
      ),
    );
  }

  void resetFlow() {
    emit(const TripsInitial());
  }
}