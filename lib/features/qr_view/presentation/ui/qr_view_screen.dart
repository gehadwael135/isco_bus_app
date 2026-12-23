import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/widgets/grediant_button.dart';
import 'package:isco_bus/features/qr_view/presentation/component/qr_matrix_box.dart';
import 'package:isco_bus/features/qr_view/presentation/component/qr_top_pill_bar.dart';
import 'package:isco_bus/features/qr_view/presentation/component/qr_widgets.dart';
import 'package:isco_bus/features/qr_view/presentation/component/review_scan_card.dart';
import 'package:isco_bus/features/qr_view/presentation/component/trip_qr_card_view.dart';
import 'package:isco_bus/features/qr_view/presentation/controller/cubit/qr_code_cubit.dart';

class QrViewScreen extends StatefulWidget {
  const QrViewScreen({super.key, this.initialMode = QrScreenMode.oneWayCard});

  final QrScreenMode initialMode;

  @override
  State<QrViewScreen> createState() => _QrViewScreenState();
}

class _QrViewScreenState extends State<QrViewScreen> {
  final _codeController = TextEditingController();

  static const double _navBarSpace = 120;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return BlocProvider(
      create: (context) => QrCodeCubit()..setMode(widget.initialMode),
      child: Scaffold(
        backgroundColor: scheme.surface,
        body: BlocConsumer<QrCodeCubit, QrCodeState>(
          listener: (context, state) {
            if (state.statusMessage.isNotEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.statusMessage)),
              );
            }
          },
          builder: (context, state) {
            final cubit = context.read<QrCodeCubit>();
            final mode = state.mode;

            if (mode == QrScreenMode.oneWayCard ||
                mode == QrScreenMode.returnCard) {
              return TripQrCardView(
                isReturnTrip: mode == QrScreenMode.returnCard,
                payload: state.qrPayload,
                onOkTap: () => cubit.setMode(
                  mode == QrScreenMode.oneWayCard
                      ? QrScreenMode.returnCard
                      : QrScreenMode.todayQr,
                ),
              );
            }

            final overlay = _overlay(cubit, state);

            return Stack(
              children: [
                Positioned.fill(
                  bottom: null,
                  child: SizedBox(
                    height: 0.5.h,
                    child: CustomPaint(
                      painter: ContourPainter(scheme.outline),
                    ),
                  ),
                ),
                SafeArea(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(
                          20,
                          4,
                          20,
                          _navBarSpace,
                        ),
                        child: mode == QrScreenMode.reviewScan
                            ? Column(
                                children: [
                                  ReviewScanCard(
                                    data: cubit.reviewFor(context.l10n),
                                    onAccept: cubit.acceptReview,
                                    onReject: () => cubit.rejectReview(
                                      context.l10n.rejected,
                                    ),
                                  ),
                                ],
                              )
                            : Column(
                                children: [
                                  QrTopPillBar(
                                    activeMode: mode,
                                    onTodayQrTap: () =>
                                        cubit.setMode(QrScreenMode.todayQr),
                                    onScanQrTap: () =>
                                        cubit.setMode(QrScreenMode.payment),
                                  ),
                                  const SizedBox(height: 20),
                                  if (mode == QrScreenMode.payment)
                                    ..._payment(cubit, state)
                                  else
                                    ..._today(cubit, state),
                                ],
                              ),
                      ),
                    ),
                  ),
                ),
                if (overlay != null) Positioned.fill(child: overlay),
              ],
            );
          },
        ),
      ),
    );
  }

  List<Widget> _today(QrCodeCubit cubit, QrCodeState state) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final scanned = state.mode == QrScreenMode.qrCreated;
    Widget blur(Widget child) => scanned
        ? ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: child,
          )
        : child;

    return [
      blur(
        Text(
          l10n.showQrToSupervisor,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant),
        ),
      ),
      const SizedBox(height: 16),
      Stack(
        alignment: Alignment.center,
        children: [
          blur(QrMatrixBox(payload: state.qrPayload)),
          if (scanned)
            Text(
              l10n.qrScannedToday,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: scheme.onPrimary,
                fontSize: 13,
                fontWeight: FontWeight.bold,
                shadows: const [Shadow(blurRadius: 8)],
              ),
            ),
        ],
      ),
      const SizedBox(height: 12),
      blur(
        Text.rich(
          TextSpan(
            text: l10n.updateAfter,
            children: [
              TextSpan(
                text: l10n.min30,
                style: const TextStyle(color: kRed, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant),
        ),
      ),
      const SizedBox(height: 30),
      CodeField(label: l10n.qrCode, value: state.codeNumber),
      const SizedBox(height: 24),
      Row(
        children: [
          ActionCard(
            icon: Icons.history,
            label: l10n.scanHistory,
            onTap: () => cubit.setMode(QrScreenMode.scanHistory),
          ),
          const SizedBox(width: 14),
          ActionCard(
            icon: Icons.download,
            label: l10n.save,
            onTap: () => cubit.saveQr(l10n.savedStatus),
          ),
        ],
      ),
    ];
  }

  List<Widget> _payment(QrCodeCubit cubit, QrCodeState state) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return [
      Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: const Color(0xFF8E99B0),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              l10n.payment,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                color: Color(0xFF26345A),
              ),
            ),
            Text(
              l10n.paymentScanHint,
              textAlign: TextAlign.center,
              style: TextStyle(color: scheme.onPrimary, fontSize: 11),
            ),
            const SizedBox(height: 14),
            Stack(
              alignment: const Alignment(0, 0.6),
              children: [
                QrMatrixBox(payload: state.qrPayload, sizeFactor: 0.4),
                Container(
                  width: (0.44.w).clamp(160.0, 260.0),
                  height: 4,
                  color: kRed,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              l10n.hold,
              style: TextStyle(color: scheme.onPrimary, fontSize: 12),
            ),
            const SizedBox(height: 6),
            CircleAvatar(
              radius: 18,
              backgroundColor: scheme.surface,
              child: const Icon(Icons.flashlight_on, color: kRed),
            ),
          ],
        ),
      ),
      const SizedBox(height: 32),
      CodeField(
        label: l10n.enterCode,
        controller: _codeController,
        onSubmitted: cubit.submitPaymentCode,
      ),
    ];
  }

  Widget? _overlay(QrCodeCubit cubit, QrCodeState state) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    Widget? child;
    switch (state.mode) {
      case QrScreenMode.scanHistory:
        child = Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.scanHistory,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: scheme.onPrimary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final item in cubit.historyFor(l10n))
                    Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      color: scheme.surfaceContainerHighest,
                      child: ListTile(
                        dense: true,
                        leading: Icon(
                          Icons.qr_code_scanner,
                          color: scheme.onSurface,
                        ),
                        title: Text(
                          item['type']!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: scheme.onSurface),
                        ),
                        subtitle: Text(
                          l10n.dataLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: scheme.onSurfaceVariant,
                            fontSize: 10,
                          ),
                        ),
                        trailing: Text(
                          item['time']!,
                          style: TextStyle(
                            color: scheme.onSurfaceVariant,
                            fontSize: 10,
                          ),
                        ),
                        onTap: () => cubit.setMode(QrScreenMode.qrDetail),
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      case QrScreenMode.qrDetail:
        child = Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${l10n.dataLabel}\n${state.qrPayload}',
                style: TextStyle(color: scheme.onSurface, fontSize: 12),
              ),
            ),
            const SizedBox(height: 16),
            QrMatrixBox(payload: state.qrPayload),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _darkButton(Icons.share, l10n.share, () {}),
                const SizedBox(width: 20),
                _darkButton(
                  Icons.save,
                  l10n.save,
                  () => cubit.saveQr(l10n.savedStatus),
                ),
              ],
            ),
          ],
        );
      case QrScreenMode.scanDone:
        child = Container(
          padding: const EdgeInsets.all(20),
          decoration: softCard(context, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ShaderMask(
                shaderCallback: (r) => const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [kRed, Color(0xFF6E0000)],
                ).createShader(r),
                child: Icon(
                  Icons.qr_code_2_rounded,
                  size: 160,
                  color: scheme.onPrimary,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.scanQrDone,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Abdelrhman',
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFA00000),
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                l10n.studentIscobusApp,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant),
              ),
              const SizedBox(height: 10),
              Text(
                l10n.happyTrip,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: scheme.onSurface),
              ),
              const SizedBox(height: 14),
              GrediantButton(
                width: double.infinity,
                height: 42,
                borderRadius: 12,
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                onTap: () => cubit.setMode(QrScreenMode.qrCreated),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    l10n.continueAction,
                    maxLines: 1,
                    style: TextStyle(
                      color: scheme.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      default:
        return null;
    }

    return GestureDetector(
      onTap: () => cubit.setMode(QrScreenMode.todayQr),
      child: ColoredBox(
        color: Colors.black.withValues(
          alpha: state.mode == QrScreenMode.scanDone ? 0.5 : 0.68,
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, _navBarSpace),
                child: GestureDetector(
                  onTap: () {},
                  child: state.mode == QrScreenMode.scanHistory
                      ? child
                      : SingleChildScrollView(child: child),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _darkButton(IconData icon, String label, VoidCallback onTap) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        IconButton.filled(
          onPressed: onTap,
          icon: Icon(icon),
          style: IconButton.styleFrom(
            backgroundColor: scheme.surfaceContainerHighest,
            foregroundColor: scheme.onSurface,
          ),
        ),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: scheme.onPrimary, fontSize: 11),
        ),
      ],
    );
  }
}
