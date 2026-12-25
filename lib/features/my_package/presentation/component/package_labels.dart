import 'package:isco_bus/core/localization/app_localizations.dart';

String termLabel(AppLocalizations l10n, int term) => [l10n.semesterOne, l10n.semesterTwo, l10n.summerPackage][term.clamp(0, 2)];

String dateLabel(DateTime date) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${date.year}-${two(date.month)}-${two(date.day)} ${two(date.hour)}:${two(date.minute)}';
}
