part of 'cashback_cubit.dart';

@immutable
sealed class CashbackState {
  final double total;
  final List<Map<String, String>> items;
  const CashbackState({this.total = 0, this.items = const []});
}

final class CashbackInitial extends CashbackState {
  const CashbackInitial({super.total, super.items});
}
