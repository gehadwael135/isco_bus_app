part of 'request_line_cubit.dart';

@immutable
sealed class RequestLineState {
  final String selectedTime;
  final bool isRequestedToday;

  const RequestLineState({
    this.selectedTime = '7:00',
    this.isRequestedToday = false,
  });
}

final class RequestLineInitial extends RequestLineState {
  const RequestLineInitial({
    super.selectedTime = '7:00',
    super.isRequestedToday = false,
  });
}

final class RequestLineTimeChanged extends RequestLineState {
  const RequestLineTimeChanged({
    required super.selectedTime,
    super.isRequestedToday = false,
  });
}

final class RequestLineSubmitted extends RequestLineState {
  const RequestLineSubmitted({
    required super.selectedTime,
    super.isRequestedToday = true,
  });
}