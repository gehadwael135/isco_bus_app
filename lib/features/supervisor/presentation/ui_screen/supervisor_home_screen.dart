import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/network/local/session.dart';
import 'package:isco_bus/features/login_or_register/presentation/ui_screen/login_or_register_screen.dart';
import 'package:isco_bus/features/profile_view/presentation/controller/cubit/profile_cubit.dart';
import 'package:isco_bus/features/qr_view/presentation/component/qr_top_pill_bar.dart';
import 'package:isco_bus/features/qr_view/presentation/component/qr_widgets.dart';
import 'package:isco_bus/features/qr_view/presentation/component/review_scan_card.dart';
import 'package:isco_bus/features/qr_view/presentation/component/scan_camera_box.dart';
import 'package:isco_bus/features/supervisor/presentation/controller/cubit/supervisor_cubit.dart';

class SupervisorHomeScreen extends StatefulWidget {
  const SupervisorHomeScreen({super.key});

  @override
  State<SupervisorHomeScreen> createState() => _SupervisorHomeScreenState();
}

class _SupervisorHomeScreenState extends State<SupervisorHomeScreen> {
  final _codeController = TextEditingController();

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _logout() async {
    await context.read<ProfileCubit>().clear();
    await Session.logout();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginOrRegisterScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;

    return BlocProvider(
      create: (_) => SupervisorCubit()..load(),
      child: BlocConsumer<SupervisorCubit, SupervisorState>(
        listener: (context, state) {
          if (state is! SupervisorReady || state.result == null) return;
          _codeController.clear();
          final message = switch (state.result!) {
            ScanResult.accepted => l10n.scanQrDone,
            ScanResult.rejected => l10n.rejected,
            ScanResult.invalid => l10n.invalidQr,
            ScanResult.alreadyScanned => l10n.alreadyScanned,
            ScanResult.notSubscribed => l10n.passengerNotSubscribed,
          };
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(message)));
        },
        builder: (context, state) {
          final cubit = context.read<SupervisorCubit>();
          final reviewing = state is SupervisorReviewing;

          return PopScope(
            canPop: !reviewing,
            onPopInvokedWithResult: (didPop, _) {
              if (!didPop) cubit.cancel();
            },
            child: Scaffold(
              backgroundColor: scheme.surface,
              appBar: AppBar(
                leading: reviewing ? BackButton(onPressed: cubit.cancel) : null,
                title: Text(l10n.supervisorTitle),
                actions: [
                  IconButton(onPressed: _logout, tooltip: l10n.logout, icon: const Icon(Icons.logout)),
                ],
              ),
              body: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(painter: ContourPainter(scheme.outline)),
                  ),
                  SafeArea(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 460),
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                          child: state is SupervisorReviewing
                              ? ReviewScanCard(
                                  passenger: state.passenger,
                                  onAccept: cubit.accept,
                                  onReject: cubit.reject,
                                )
                              : Column(
                                  children: [
                                    const QrTopPillBar(isScan: true),
                                    const SizedBox(height: 12),
                                    Text(
                                      '${l10n.scannedCount}: ${state.scanned}',
                                      style: TextStyle(color: scheme.onSurfaceVariant),
                                    ),
                                    const SizedBox(height: 12),
                                    ScanCameraBox(onCode: cubit.submitCode),
                                    const SizedBox(height: 32),
                                    CodeField(
                                      label: l10n.enterCode,
                                      controller: _codeController,
                                      onSubmitted: cubit.submitCode,
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
