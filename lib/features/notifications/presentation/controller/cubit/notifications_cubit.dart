import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit() : super(const NotificationsInitial());

  Future<void> load() async {
    // TODO(API): emit NotificationsInitial with the server data
  }
}
