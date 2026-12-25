part of 'checkout_cubit.dart';

@immutable
sealed class CheckoutState {
  final int method;
  final bool loading;
  final bool paid;
  const CheckoutState({this.method = 0, this.loading = false, this.paid = false});
}

final class CheckoutInitial extends CheckoutState {
  const CheckoutInitial({super.method, super.loading, super.paid});
}
