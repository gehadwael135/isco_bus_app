part of 'request_city_cubit.dart';

@immutable
sealed class RequestCityState {
  final bool loading;
  final bool sent;
  const RequestCityState({this.loading = false, this.sent = false});
}

final class RequestCityInitial extends RequestCityState {
  const RequestCityInitial({super.loading, super.sent});
}
