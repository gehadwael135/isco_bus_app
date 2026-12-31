import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:isco_bus/core/network/local/scan_store.dart';
import 'package:isco_bus/features/supervisor/domain/entities/passenger.dart';

part 'supervisor_state.dart';

class SupervisorCubit extends Cubit<SupervisorState> {
  SupervisorCubit() : super(const SupervisorInitial());

  void load() => _ready();

  void submitCode(String raw) {
    if (state is SupervisorReviewing || raw.trim().isEmpty) return;
    final passenger = ScanStore.find(raw);
    if (passenger == null) return _ready(ScanResult.invalid);
    if ((int.tryParse(passenger['remainingDays']) ?? 0) <= 0) {
      return _ready(ScanResult.notSubscribed);
    }
    if (ScanStore.todayFor(passenger.id) != null) return _ready(ScanResult.alreadyScanned);
    emit(SupervisorReviewing(passenger: passenger, scanned: state.scanned));
  }

  Future<void> accept() async {
    final current = state;
    if (current is! SupervisorReviewing) return;
    await ScanStore.add(current.passenger.id);
    if (!isClosed) _ready(ScanResult.accepted);
  }

  void reject() => _ready(ScanResult.rejected);

  void cancel() => _ready();

  void _ready([ScanResult? result]) =>
      emit(SupervisorReady(result: result, scanned: ScanStore.today().length));
}
