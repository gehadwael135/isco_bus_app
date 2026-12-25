part of 'my_package_cubit.dart';

@immutable
sealed class MyPackageState {
  final SubscribedPackage? selected;
  final Duration left;
  const MyPackageState({this.selected, this.left = Duration.zero});

  int get days => left.inDays;
  int get hours => left.inHours % 24;
  int get minutes => left.inMinutes % 60;
  int get seconds => left.inSeconds % 60;
}

final class MyPackageInitial extends MyPackageState {
  const MyPackageInitial();
}

final class MyPackageUpdated extends MyPackageState {
  const MyPackageUpdated({super.selected, super.left});
}
