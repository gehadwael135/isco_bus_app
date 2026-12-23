import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/network/local/cashe_helper.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit() : super(_load());

  static const storageKey = 'language_code';

  static const Locale english = Locale('en', 'US');
  static const Locale arabic = Locale('ar', 'EG');

  static Locale _load() {
    final stored = CacheHelper.getCacheData(key: storageKey);
    if (stored == arabic.languageCode) {
      return arabic;
    }
    return english;
  }

  Future<void> setLocale(Locale locale) async {
    if (state.languageCode == locale.languageCode) return;
    await CacheHelper.saveCacheData(
      key: storageKey,
      value: locale.languageCode,
    );
    emit(locale);
  }

  Future<void> setEnglish() => setLocale(english);

  Future<void> setArabic() => setLocale(arabic);
}
