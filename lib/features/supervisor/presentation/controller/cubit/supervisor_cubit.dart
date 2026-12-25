import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'supervisor_state.dart';

class SupervisorCubit extends Cubit<SupervisorState> {
  SupervisorCubit() : super(const SupervisorInitial());

  Future<void> load() async {
    // TODO(API): today's trip and scanned passengers
  }
}
