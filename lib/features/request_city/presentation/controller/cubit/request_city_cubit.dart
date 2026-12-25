import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'request_city_state.dart';

class RequestCityCubit extends Cubit<RequestCityState> {
  RequestCityCubit() : super(const RequestCityInitial());

  Future<void> send({required String city, required String university, required String pickup}) async {
    emit(const RequestCityInitial(loading: true));
    // TODO(API): send the request
    emit(const RequestCityInitial(sent: true));
  }
}
