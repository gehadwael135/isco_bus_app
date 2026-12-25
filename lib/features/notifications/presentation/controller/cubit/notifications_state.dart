part of 'notifications_cubit.dart';

@immutable
sealed class NotificationsState {
  final List<Map<String, String>> items;
  const NotificationsState({this.items = const []});
}

final class NotificationsInitial extends NotificationsState {
  const NotificationsInitial({super.items});
}
