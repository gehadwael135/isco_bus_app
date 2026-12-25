import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'social_auth_state.dart';

class SocialAuthCubit extends Cubit<SocialAuthState> {
  SocialAuthCubit() : super(const SocialAuthInitial());

  Future<void> signIn(String provider) async {
    // TODO(SDK + API): needs the Google / Facebook / Apple app keys, then send the token to the server
    emit(SocialAuthUnavailable(provider));
  }
}
