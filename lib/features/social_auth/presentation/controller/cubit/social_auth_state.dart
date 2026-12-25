part of 'social_auth_cubit.dart';

@immutable
sealed class SocialAuthState {
  const SocialAuthState();
}

final class SocialAuthInitial extends SocialAuthState {
  const SocialAuthInitial();
}

final class SocialAuthUnavailable extends SocialAuthState {
  final String provider;
  const SocialAuthUnavailable(this.provider);
}
