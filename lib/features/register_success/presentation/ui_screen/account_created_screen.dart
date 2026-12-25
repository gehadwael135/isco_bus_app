import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/widgets/app_page.dart';
import 'package:isco_bus/core/widgets/go_home.dart';

class AccountCreatedScreen extends StatelessWidget {
  const AccountCreatedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SuccessView(title: l10n.accountCreated, subtitle: l10n.accountCreatedSub, button: l10n.goHome, onTap: () => goHome(context));
  }
}
