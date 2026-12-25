import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';
import 'package:isco_bus/core/network/local/cashe_helper.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial(data: _read()));

  static Map<String, String> _read() {
    final raw = CacheHelper.getCacheData(key: 'profile');
    return raw is String ? Map<String, String>.from(jsonDecode(raw)) : {};
  }

  Future<void> update(Map<String, String> changes) async {
    final data = {...state.data, ...changes};
   
    await CacheHelper.saveCacheData(key: 'profile', value: jsonEncode(data));
    emit(ProfileInitial(data: data));
  }

 
  Future<void> pickPhoto() async {
    final file = await ImagePicker().pickImage(source: ImageSource.gallery, maxWidth: 600, imageQuality: 80);
    if (file == null) return;
    await update({'photo': base64Encode(await file.readAsBytes())});
  }

  Future<void> clear() async {
    await CacheHelper.removeCacheData(key: 'profile');
    emit(const ProfileInitial());
  }
}
