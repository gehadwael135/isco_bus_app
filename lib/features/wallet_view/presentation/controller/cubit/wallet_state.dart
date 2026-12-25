part of 'wallet_cubit.dart';

@immutable
sealed class WalletState {
  final double balance;
  final List<Map<String, String>> items;
  const WalletState({this.balance = 0, this.items = const []});
}

final class WalletInitial extends WalletState {
  const WalletInitial({super.balance, super.items});
}
