import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  OtpCubit() : super(const OtpInitial());
  Timer? _timer;

  void startTimer() {
    _timer?.cancel();
    emit(const OtpInitial());
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      emit(OtpInitial(seconds: state.seconds - 1));
      if (state.seconds == 0) timer.cancel();
    });
  }

  void resend() {
    if (state.seconds > 0) return;
    // TODO(API): resend the code
    startTimer();
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
