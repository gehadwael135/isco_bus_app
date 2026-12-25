part of 'reset_password_cubit.dart';

@immutable
sealed class ResetPasswordState {
  final bool loading;
  const ResetPasswordState({this.loading = false});
}

final class ResetPasswordInitial extends ResetPasswordState {
  const ResetPasswordInitial({super.loading});
}
