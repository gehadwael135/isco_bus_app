part of 'my_package_cubit.dart';

@immutable
sealed class MyPackageState {
  final String selectedPackageName;
  final int days;
  final int hours;
  final int minutes;
  final int seconds;

  const MyPackageState({
    this.selectedPackageName = 'Semeter Two',
    this.days = 30,
    this.hours = 12,
    this.minutes = 25,
    this.seconds = 4,
  });
}

final class MyPackageInitial extends MyPackageState {
  const MyPackageInitial();
}

final class MyPackageUpdated extends MyPackageState {
  const MyPackageUpdated({
    required super.selectedPackageName,
    required super.days,
    required super.hours,
    required super.minutes,
    required super.seconds,
  });
}