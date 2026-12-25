import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'cashback_state.dart';

class CashbackCubit extends Cubit<CashbackState> {
  CashbackCubit() : super(const CashbackInitial());

  Future<void> load() async {
    // TODO(API): emit CashbackInitial with the server data
  }
}
