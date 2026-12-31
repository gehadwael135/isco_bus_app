import 'package:isco_bus/features/qr_view/presentation/component/save_qr.dart';
import 'package:bloc/bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:meta/meta.dart';
import 'package:isco_bus/core/network/local/scan_store.dart';
import 'package:isco_bus/features/supervisor/domain/entities/passenger.dart';

part 'qr_code_state.dart';

class QrCodeCubit extends Cubit<QrCodeState> {
  QrCodeCubit() : super(const QrCodeInitial());

  List<Map<String, String>> historyFor(AppLocalizations l10n) => [
        {'type': l10n.oneWayTrip, 'time': l10n.scanHist1},
        {'type': l10n.returnTrip, 'time': l10n.scanHist2},
        {'type': l10n.oneWayTrip, 'time': l10n.scanHist3},
        {'type': l10n.returnTrip, 'time': l10n.scanHist4},
        {'type': l10n.oneWayTrip, 'time': l10n.scanHist5},
        {'type': l10n.returnTrip, 'time': l10n.scanHist6},
      ];

  void setMode(QrScreenMode mode) {
    switch (mode) {
      case QrScreenMode.todayQr:
      case QrScreenMode.scanDone:
      case QrScreenMode.qrCreated:
        _showToday();
      case QrScreenMode.returnCard:
        _emit(mode, payload: 'ISCOBUS-TRIP-01-RETURN');
      case QrScreenMode.qrDetail:
        _emit(mode, payload: 'ISCOBUS-DETAIL-QR-777');
      default:
        _emit(mode);
    }
  }

  void refresh() {
    const todayModes = [QrScreenMode.todayQr, QrScreenMode.scanDone, QrScreenMode.qrCreated];
    if (todayModes.contains(state.mode)) _showToday();
  }

  Future<void> confirmScan() async {
    await ScanStore.markSeen(Passenger.current().id);
    if (!isClosed) _showToday();
  }

  void _showToday() {
    final passenger = Passenger.current();
    ScanStore.register(passenger);
    final record = ScanStore.todayFor(passenger.id);
    final mode = record == null
        ? QrScreenMode.todayQr
        : record.seen
            ? QrScreenMode.qrCreated
            : QrScreenMode.scanDone;

    emit(
      QrCodeUpdated(
        mode: mode,
        qrPayload: passenger.toQr(),
        codeNumber: passenger.code,
        userName: passenger.name,
        accountType: passenger['accountType'],
      ),
    );
  }

  void _emit(QrScreenMode mode, {String? payload, String message = ''}) {
    emit(
      QrCodeUpdated(
        mode: mode,
        qrPayload: payload ?? state.qrPayload,
        codeNumber: state.codeNumber,
        statusMessage: message,
        userName: state.userName,
        accountType: state.accountType,
      ),
    );
  }

  Future<void> saveQr({required String saved, required String failed}) async {
    try {
      await saveQrToGallery(state.qrPayload);
      if (!isClosed) notify(saved);
    } catch (_) {
      if (!isClosed) notify(failed);
    }
  }

  void notify(String message) => _emit(state.mode, message: message);
}
