import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:isco_bus/core/network/local/package_store.dart';

part 'my_package_state.dart';

class MyPackageCubit extends Cubit<MyPackageState> {
  MyPackageCubit({int? term}) : super(const MyPackageInitial()) {
    final packages = PackageStore.all();
    if (packages.isEmpty) return;
    select(packages.firstWhere((p) => p.term == term, orElse: () => packages.first));
  }

  Timer? _timer;

  List<SubscribedPackage> get packages => PackageStore.all();

  void select(SubscribedPackage package) {
    _timer?.cancel();
    _tick(package);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick(package));
  }

  void _tick(SubscribedPackage package) {
    final left = package.end.difference(DateTime.now());
    emit(MyPackageUpdated(selected: package, left: left.isNegative ? Duration.zero : left));
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
