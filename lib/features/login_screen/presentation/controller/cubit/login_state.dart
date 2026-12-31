part of 'login_cubit.dart';

@immutable
sealed class LoginState {}
final class LoginInitial extends LoginState {}
final class SecureSuccess extends LoginState {}
final class RoleChanged extends LoginState {}

