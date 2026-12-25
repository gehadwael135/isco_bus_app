import 'package:isco_bus/core/network/local/session.dart';
import 'package:isco_bus/features/login_or_register/presentation/ui_screen/login_or_register_screen.dart';
import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/widgets/app_page.dart';
import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/features/supervisor/presentation/controller/cubit/supervisor_cubit.dart';
import 'package:isco_bus/features/qr_view/presentation/ui/qr_view_screen.dart';
import 'package:isco_bus/features/qr_view/presentation/controller/cubit/qr_code_cubit.dart';

class SupervisorHomeScreen extends StatelessWidget {
  const SupervisorHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (_) => SupervisorCubit()..load(),
      child: BlocBuilder<SupervisorCubit, SupervisorState>(
        builder: (context, state) {
          final cubit = context.read<SupervisorCubit>();
          return AppPage(title: l10n.supervisorTitle, children: [
            InfoCard(icon: Icons.people, title: l10n.scannedCount, subtitle: '${state.scanned}'),
            PrimaryButton(label: l10n.scanQrAction, onTap: () => push(context, const QrViewScreen(initialMode: QrScreenMode.payment))),
            PrimaryButton(
              label: l10n.logout,
              onTap: () async {
                await Session.logout();
                if (!context.mounted) return;
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginOrRegisterScreen()),
                  (route) => false,
                );
              },
            ),
          ]);
        },
      ),
    );
  }
}
