import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/features/qr_view/presentation/component/qr_widgets.dart';

class TripQrCardView extends StatelessWidget {
  const TripQrCardView({
    super.key,
    required this.isReturnTrip,
    required this.payload,
    required this.onOkTap,
  });

  final bool isReturnTrip;
  final String payload;
  final VoidCallback onOkTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;

    return ColoredBox(
      color: scheme.surface,
      child: CustomPaint(
        painter: _WavesPainter(),
        child: SafeArea(
          child: Stack(
            children: [
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 36),
                  child: Column(
                    children: [
                      Icon(
                        Icons.qr_code_scanner,
                        size: (0.42.w).clamp(130.0, 200.0),
                        color: scheme.onSurface,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        l10n.qrCodeTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          color: scheme.onSurface,
                        ),
                      ),
                      Container(
                        width: 80,
                        height: 2.5,
                        margin: const EdgeInsetsDirectional.only(start: 40),
                        color: kRed,
                      ),
                      const SizedBox(height: 10),
                      Text.rich(
                        TextSpan(
                          text: l10n.codeIsFor,
                          children: [
                            TextSpan(
                              text: isReturnTrip ? l10n.theReturn : l10n.oneWay,
                              style: const TextStyle(color: kRed),
                            ),
                            TextSpan(text: l10n.tripOnly),
                          ],
                        ),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: scheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l10n.qrWarning,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.3,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              PositionedDirectional(
                end: 20,
                top: 8,
                child: TextButton(
                  onPressed: onOkTap,
                  child: Row(
                    children: [
                      Text(
                        l10n.ok,
                        style: TextStyle(
                          color: scheme.onPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 4),
                     Transform.flip(
  flipX: Directionality.of(context) == TextDirection.rtl,
  child: Icon(
    Icons.arrow_forward,
    color: scheme.onPrimary,
    size: 18,
  ),
),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WavesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;

    void wave(Path path, Alignment begin, Alignment end) {
      canvas.drawShadow(path, Colors.black, 10, false);
      canvas.drawPath(
        path,
        Paint()
          ..shader = LinearGradient(
            begin: begin,
            end: end,
            colors: const [kRed, kDarkRed],
          ).createShader(path.getBounds()),
      );
    }

    wave(
      Path()
        ..lineTo(w, 0)
        ..lineTo(w, h * 0.11)
        ..cubicTo(w * 0.8, h * 0.04, w * 0.42, h * 0.03, w * 0.3, h * 0.14)
        ..cubicTo(w * 0.22, h * 0.22, w * 0.12, h * 0.245, 0, h * 0.255)
        ..close(),
      Alignment.topCenter,
      Alignment.bottomCenter,
    );
    wave(
      Path()
        ..moveTo(w * 0.14, h)
        ..cubicTo(w * 0.48, h * 0.93, w * 0.66, h * 0.83, w, h * 0.82)
        ..lineTo(w, h)
        ..close(),
      Alignment.bottomCenter,
      Alignment.topCenter,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
