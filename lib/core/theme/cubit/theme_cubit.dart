import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/network/local/cashe_helper.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(_load());

  static const _storageKey = 'theme_mode';

  static ThemeMode _load() {
    final stored = CacheHelper.getCacheData(key: _storageKey);
    if (stored == ThemeMode.dark.name) {
      return ThemeMode.dark;
    }
    return ThemeMode.light;
  }

  Future<void> setLightMode() => _setMode(ThemeMode.light);

  Future<void> setDarkMode() => _setMode(ThemeMode.dark);

  Future<void> _setMode(ThemeMode mode) async {
    if (state == mode) return;
    await CacheHelper.saveCacheData(key: _storageKey, value: mode.name);
    emit(mode);
  }
}