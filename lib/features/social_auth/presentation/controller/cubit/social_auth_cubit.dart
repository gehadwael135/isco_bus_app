import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'social_auth_state.dart';

class SocialAuthCubit extends Cubit<SocialAuthState> {
  SocialAuthCubit() : super(const SocialAuthInitial());

  Future<void> signIn(String provider) async {
    emit(SocialAuthUnavailable(provider));
  }
}
