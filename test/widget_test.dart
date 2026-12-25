import 'package:flutter_test/flutter_test.dart';
import 'package:isco_bus/core/localization/app_strings.dart';

void main() {
  test('Arabic and English have the same keys', () {
    expect(appTranslations['ar']!.keys.toSet(), appTranslations['en']!.keys.toSet());
  });
}
