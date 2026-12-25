import 'package:isco_bus/core/network/local/cashe_helper.dart';

class Session {
  static bool get seenOnboarding => CacheHelper.getCacheData(key: 'seenOnboarding') == true;
  static bool get isLoggedIn => CacheHelper.getCacheData(key: 'isLoggedIn') == true;
  static bool get isSupervisor => CacheHelper.getCacheData(key: 'role') == 'supervisor';

  static Future<void> finishOnboarding() => CacheHelper.saveCacheData(key: 'seenOnboarding', value: true);

  static Future<void> login({String role = 'user'}) async {
    
    await CacheHelper.saveCacheData(key: 'role', value: role);
    await CacheHelper.saveCacheData(key: 'isLoggedIn', value: true);
  }

  static Future<void> logout() async {
    for (final key in ['isLoggedIn', 'role', 'isSubscribed', 'packages']) {
      await CacheHelper.removeCacheData(key: key);
    }
  }
}
