part of 'package_cubit.dart';

@immutable
sealed class PackageState {
  final int selectedTermIndex;
  final String? selectedSeat;

  const PackageState({
    this.selectedTermIndex = -1,
    this.selectedSeat,
  });

  bool get isTermSelected => selectedTermIndex >= 0;
  
}

final class PackageInitial extends PackageState {
  const PackageInitial({
    super.selectedTermIndex = -1,
    super.selectedSeat,
  });
}

final class PackageTermChanged extends PackageState {
  const PackageTermChanged({
    required super.selectedTermIndex,
    super.selectedSeat,
  });
}

final class PackageSeatChanged extends PackageState {
  const PackageSeatChanged({
    required super.selectedTermIndex,
    super.selectedSeat,
  });
  
}
