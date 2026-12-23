import 'package:bloc/bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:meta/meta.dart';

part 'my_package_state.dart';

class MyPackageCubit extends Cubit<MyPackageState> {
  MyPackageCubit() : super(MyPackageInitial());
  final List<String> availablePackages = const [
    'Semeter Two',
    'Semeter One',
    'Summer Package',
  ];

  String packageLabel(AppLocalizations l10n, String name) {
    switch (name) {
      case 'Semeter One':
        return l10n.semesterOne;
      case 'Summer Package':
        return l10n.summerPackage;
      default:
        return l10n.semesterTwo;
    }
  }

  String startDateFor(AppLocalizations l10n) => l10n.subscriptionStartDateValue;

  String cashTextFor(AppLocalizations l10n) => l10n.cashAmount('4750');

  String totalTripsTextFor(AppLocalizations l10n) => l10n.totalTripsUnlimited;

  void selectPackage(String packageName) {
    emit(
      MyPackageUpdated(
        selectedPackageName: packageName,
        days: state.days,
        hours: state.hours,
        minutes: state.minutes,
        seconds: state.seconds,
      ),
    );
  }

}
