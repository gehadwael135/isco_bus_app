part of 'faq_cubit.dart';

@immutable
sealed class FaqState {
  final int opened;
  const FaqState({this.opened = -1});
}

final class FaqInitial extends FaqState {
  const FaqInitial({super.opened});
}
