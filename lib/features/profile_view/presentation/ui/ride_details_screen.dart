import 'package:isco_bus/core/widgets/not_subscribed.dart';
import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/widgets/app_page.dart';
import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:isco_bus/features/qr_view/presentation/ui/qr_view_screen.dart';
import 'package:isco_bus/features/qr_view/presentation/controller/cubit/qr_code_cubit.dart';

class RideDetailsScreen extends StatelessWidget {
  const RideDetailsScreen({super.key, required this.ride});
  final Map<String, dynamic> ride;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppPage(
      title: l10n.rideDetails,
      children: [
        InfoCard(
          icon: Icons.directions_bus,
          title: ride['busName'].toString(),
          subtitle:
              'ID ${ride['rideId']}\n${ride['date'] == 'Today' ? l10n.today : ride['date']}',
        ),
        PrimaryButton(
          label: l10n.showQr,
          onTap: () => isSubscribed
              ? push(context, const QrViewScreen(initialMode: QrScreenMode.todayQr))
              : showNotSubscribed(context),
        ),
      ],
    );
  }
}
