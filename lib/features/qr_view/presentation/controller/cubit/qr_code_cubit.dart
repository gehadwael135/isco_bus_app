import 'package:isco_bus/features/qr_view/presentation/component/save_qr.dart';
import 'package:bloc/bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:meta/meta.dart';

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

  Map<String, String> reviewFor(AppLocalizations l10n) => {
        'name': 'Abdelrhman Kamal Abdelshakor',
        'email': 'abdelrhman77@iscoBus.com',
        'university': l10n.zagazigNationalUniversitySingle,
        'city': l10n.cityZagazig,
        'academicYear': '3',
        'line': '2',
        'remainingDays': '30',
        'remainingAmount': l10n.amountEgp('1500'),
      };

  void setMode(QrScreenMode mode) {
    final String payload = switch (mode) {
      QrScreenMode.returnCard => 'ISCOBUS-TRIP-01-RETURN',
      QrScreenMode.todayQr => 'ISCOBUS-TODAY-QR-888333',
      QrScreenMode.qrDetail => 'ISCOBUS-DETAIL-QR-777',
      QrScreenMode.qrCreated => 'ISCOBUS-CREATED-QR-999',
      _ => state.qrPayload,
    };

    emit(
      QrCodeUpdated(
        mode: mode,
        qrPayload: payload,
        codeNumber: state.codeNumber,
      ),
    );
  }

  void submitPaymentCode(String code) {
    final cleaned = code.trim().isEmpty ? '******123' : code.trim();
    emit(
      QrCodeUpdated(
        mode: QrScreenMode.reviewScan,
        qrPayload: 'ISCOBUS-PAY-$cleaned',
        codeNumber: cleaned,
      ),
    );
  }

  void acceptReview() {
    emit(
      QrCodeUpdated(
        mode: QrScreenMode.scanDone,
        qrPayload: state.qrPayload,
        codeNumber: state.codeNumber,
      ),
    );
  }

  void rejectReview(String message) {
    emit(
      QrCodeUpdated(
        mode: QrScreenMode.payment,
        qrPayload: state.qrPayload,
        codeNumber: state.codeNumber,
        statusMessage: message,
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

  void notify(String message) {
    emit(
      QrCodeUpdated(
        mode: state.mode,
        qrPayload: state.qrPayload,
        codeNumber: state.codeNumber,
        statusMessage: message,
      ),
    );
  }
}
