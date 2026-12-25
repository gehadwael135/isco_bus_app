import 'package:isco_bus/core/localization/app_localizations.dart';

String genderLabel(AppLocalizations l10n, String value) => switch (value) {
      'male' => l10n.male,
      'female' => l10n.female,
      _ => value,
    };

String genderKey(String text) {
  for (final locale in AppLocalizations.supportedLocales) {
    final l10n = AppLocalizations(locale);
    if (text == l10n.male) return 'male';
    if (text == l10n.female) return 'female';
  }
  return text;
}
