import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/widgets/app_page.dart';
import 'package:isco_bus/core/widgets/go_home.dart';

class CallUsScreen extends StatelessWidget {
  const CallUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    Future<void> open(String url, String value) async {
      final messenger = ScaffoldMessenger.of(context);
      if (!await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) {
        await Clipboard.setData(ClipboardData(text: value));
        messenger.showSnackBar(SnackBar(content: Text(l10n.copied)));
      }
    }

    return AppPage(title: l10n.callUs, children: [
      for (final phone in ['01031860034', '01031860038'])
        InfoCard(icon: Icons.phone, title: l10n.phoneLabel, subtitle: phone, onTap: () => open('tel:$phone', phone)),
      InfoCard(icon: Icons.chat, title: 'WhatsApp', subtitle: '01031860034', onTap: () => open('https://wa.me/201031860034', '01031860034')),
      InfoCard(icon: Icons.language, title: l10n.websiteLabel, subtitle: 'iscobus.com', onTap: () => open('https://iscobus.com', 'iscobus.com')),
    ]);
  }
}
