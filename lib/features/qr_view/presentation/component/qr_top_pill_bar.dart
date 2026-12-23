import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/features/qr_view/presentation/component/qr_widgets.dart';
import 'package:isco_bus/features/qr_view/presentation/controller/cubit/qr_code_cubit.dart';

class QrTopPillBar extends StatelessWidget {
  const QrTopPillBar({
    super.key,
    required this.activeMode,
    required this.onTodayQrTap,
    required this.onScanQrTap,
  });

  final QrScreenMode activeMode;
  final VoidCallback onTodayQrTap;
  final VoidCallback onScanQrTap;

  @override
  Widget build(BuildContext context) {
    final isScan = activeMode == QrScreenMode.payment;
    final l10n = context.l10n;
    final onPrimary = Theme.of(context).colorScheme.onPrimary;

    return Column(
      children: [
        GestureDetector(
          onTap: isScan ? onTodayQrTap : onScanQrTap,
          child: Container(
            width: (0.34.w).clamp(120.0, 160.0),
            height: 42,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [kRed, kDarkRed],
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isScan ? Icons.qr_code_scanner : Icons.qr_code_2,
                  color: onPrimary,
                  size: 18,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      isScan ? l10n.scanQr : l10n.todayQr,
                      maxLines: 1,
                      style: TextStyle(
                        color: onPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
