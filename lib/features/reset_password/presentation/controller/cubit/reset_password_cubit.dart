import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit() : super(const ResetPasswordInitial());

  Future<void> submit(String password) async {
    emit(const ResetPasswordInitial(loading: true));
    // TODO(API): send the new password
    emit(const ResetPasswordInitial());
  }
}
