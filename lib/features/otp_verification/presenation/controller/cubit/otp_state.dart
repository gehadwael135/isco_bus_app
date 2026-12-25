part of 'otp_cubit.dart';

@immutable
sealed class OtpState {
  final int seconds;
  const OtpState({this.seconds = 90});
}

final class OtpInitial extends OtpState {
  const OtpInitial({super.seconds});
}
