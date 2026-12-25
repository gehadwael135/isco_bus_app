import 'package:isco_bus/core/network/local/package_store.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:isco_bus/core/network/local/cashe_helper.dart';
part 'checkout_state.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit() : super(const CheckoutInitial());

  void selectMethod(int index) => emit(CheckoutInitial(method: index));

  Future<void> pay({required int term, required String seat}) async {
    emit(CheckoutInitial(method: state.method, loading: true));
    // TODO(API): create the payment, save the flag only after the server confirms it
    await PackageStore.add(SubscribedPackage(term: term, seat: seat, method: state.method, start: DateTime.now()));
    await CacheHelper.saveCacheData(key: 'isSubscribed', value: true);
    emit(CheckoutInitial(method: state.method, paid: true));
  }
}
