part of 'profile_cubit.dart';

@immutable
sealed class ProfileState {
  final Map<String, String> data;
  const ProfileState({this.data = const {}});

  String get name => data['name'] ?? (email.isEmpty ? 'ISCO BUS' : email.split('@').first);
  String get email => data['email'] ?? '';
}

final class ProfileInitial extends ProfileState {
  const ProfileInitial({super.data});
}
