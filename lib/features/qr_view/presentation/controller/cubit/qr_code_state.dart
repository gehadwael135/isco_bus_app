part of 'qr_code_cubit.dart';

enum QrScreenMode {
  oneWayCard,
  returnCard,
  todayQr,
  scanHistory,
  qrDetail,
  scanDone,
  qrCreated,
}

@immutable
sealed class QrCodeState {
  final QrScreenMode mode;
  final String qrPayload;
  final String codeNumber;
  final String statusMessage;
  final String userName;
  final String accountType;

  const QrCodeState({
    this.mode = QrScreenMode.oneWayCard,
    this.qrPayload = 'ISCOBUS-TRIP-01-ONEWAY',
    this.codeNumber = '******123',
    this.statusMessage = '',
    this.userName = '',
    this.accountType = 'Student',
  });
}

final class QrCodeInitial extends QrCodeState {
  const QrCodeInitial();
}

final class QrCodeUpdated extends QrCodeState {
  const QrCodeUpdated({
    required super.mode,
    required super.qrPayload,
    required super.codeNumber,
    super.statusMessage = '',
    super.userName,
    super.accountType,
  });
}