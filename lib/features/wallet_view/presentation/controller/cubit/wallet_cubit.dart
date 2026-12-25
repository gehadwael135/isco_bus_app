import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'wallet_state.dart';

class WalletCubit extends Cubit<WalletState> {
  WalletCubit() : super(const WalletInitial());

  Future<void> load() async {
    // TODO(API): emit WalletInitial with the server data
  }
}
