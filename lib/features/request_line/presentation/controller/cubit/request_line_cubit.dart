import 'package:bloc/bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:meta/meta.dart';

part 'request_line_state.dart';

class RequestLineCubit extends Cubit<RequestLineState> {
  RequestLineCubit() : super(RequestLineInitial());

  String universityTitleFor(AppLocalizations l10n) =>
      l10n.zagazigNationalUniversity;

  String ratingTextFor(AppLocalizations l10n) => l10n.ratingOutOf('4.8');

  String noteTextFor(AppLocalizations l10n) => l10n.requestLineNote;

  final List<String> availableTimes = const [
    '7:00',
    '7:30',
    '8:00',
    '8:30',
  ];
final List<String> busBadges = const [
    'assets/images/red_bus_side.png',
    'assets/images/gold_bus_side.png',
    'assets/images/dark_red_bus_side.png',
    
  ];
  void selectTime(String time) {
    emit(
      RequestLineTimeChanged(
        selectedTime: time,
        isRequestedToday: state.isRequestedToday,
      ),
    );
  }

  void requestToday() {
    emit(
      RequestLineSubmitted(
        selectedTime: state.selectedTime,
        isRequestedToday: true,
      ),
    );
  }
}