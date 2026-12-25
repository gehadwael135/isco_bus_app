import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/network/local/package_store.dart';
import 'package:isco_bus/core/widgets/app_page.dart';
import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:isco_bus/features/my_package/presentation/component/package_labels.dart';
import 'package:isco_bus/features/my_package/presentation/ui_screen/my_package_screen.dart';
import 'package:isco_bus/features/subscribe_now/presentation/ui_screen/subscribe_now_screen.dart';

class MyPackagesScreen extends StatelessWidget {
  const MyPackagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final packages = PackageStore.all();
    return AppPage(
      title: l10n.myPackages,
      children: [
        if (packages.isEmpty)
          InfoCard(icon: Icons.inventory_2_outlined, title: l10n.noPackages),
        for (final package in packages)
          InfoCard(
            icon: Icons.directions_bus,
            title: termLabel(l10n, package.term),
            subtitle:
                '${l10n.seatLabel}: ${package.seat}\n${l10n.endDate}: ${dateLabel(package.end)}',
            onTap: () => push(context, MyPackageScreen(term: package.term)),
          ),
        PrimaryButton(
          label: l10n.subscribeNow,
          onTap: () => push(context, SubscribeNowScreen()),
        ),
      ],
    );
  }
}
