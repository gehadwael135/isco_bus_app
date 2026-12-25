import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'faq_state.dart';

class FaqCubit extends Cubit<FaqState> {
  FaqCubit() : super(const FaqInitial());

  void toggle(int index) => emit(FaqInitial(opened: state.opened == index ? -1 : index));
}
