import 'package:bloc/bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:meta/meta.dart';

part 'package_state.dart';

class PackageCubit extends Cubit<PackageState> {
  PackageCubit() : super(PackageInitial());

  List<String> termsFor(AppLocalizations l10n) => [
        l10n.firstTerm,
        l10n.secondTerm,
        l10n.summer,
      ];

 

  final List<String> seatCodes = const [
    'A1', 'A2', 'A3', 'A4',
    'B1', 'B2', 'B3', 'B4',
    'C1', 'C2', 'C3', 'C4',
    'D1', 'D2', 'D3', 'D4',
    'E1', 'E2', 'E3', 'E4',
    'F1', 'F2', 'F3', 'F4',
    'G1', 'G2', 'G3', 'G4',
  ];

  void selectTerm(int index) {
    emit(
      PackageTermChanged(
        selectedTermIndex: index,
        selectedSeat: state.selectedSeat,
      ),
    );
  }

  void toggleSeat(String seat) {
    final String? nextSeat = state.selectedSeat == seat ? null : seat;
    emit(
      PackageSeatChanged(
        selectedTermIndex: state.selectedTermIndex,
        selectedSeat: nextSeat,
      ),
    );
  }

}
