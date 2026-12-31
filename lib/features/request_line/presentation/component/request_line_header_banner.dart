import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/widgets/glassify_widget.dart';

class RequestLineHeaderBanner extends StatelessWidget {
  const RequestLineHeaderBanner({
    super.key,
    required this.onBack,
    required this.busBadges,
  });

  final VoidCallback onBack;
  final List<String> busBadges;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      height: (0.48.h).clamp(320.0, 460.0),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/bus_700_3.png',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => ColoredBox(
              color: scheme.surfaceContainerHighest,
              child: Center(
                child: Icon(
                  Icons.directions_bus,
                  color: scheme.onSurfaceVariant,
                  size: 48,
                ),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Align(
              alignment: AlignmentDirectional.topStart,
              child: Padding(
                padding: EdgeInsetsDirectional.only(start: 0.04.w, top: 0.012.h),
                child: InkWell(
                  onTap: onBack,
                  customBorder: const CircleBorder(),
                  child: Container(
                    width: (0.06.w).clamp(22.0, 30.0),
                    height: (0.06.w).clamp(22.0, 30.0),
                    decoration: BoxDecoration(
                      color: scheme.surface,
                      shape: BoxShape.circle,
                    ),
                    child: Transform.flip(
  flipX: Directionality.of(context) == TextDirection.rtl,
  child: Icon(
    Icons.chevron_left,
    color: scheme.onSurface,
    size: (0.045.w).clamp(16.0, 22.0),
  ),
),
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: EdgeInsets.only(top: 0.012.h),
                child: const _RequestLineLogo(),
              ),
            ),
          ),
          PositionedDirectional(
            end: 0.045.w,
            bottom: (0.07.h).clamp(40.0, 70.0),
            child: _BusThumbnails(images: busBadges),
          ),
        ],
      ),
    );
  }
}

class _RequestLineLogo extends StatelessWidget {
  const _RequestLineLogo();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final double fs = (0.06.w).clamp(16.0, 20.0);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Color(0xFFE50000),
                Color(0xFF7A0000),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            l10n.requestWord,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: scheme.onPrimary,
              fontWeight: FontWeight.w800,
              fontSize: fs,
            ),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          l10n.lineWord,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: scheme.onSurface,
            fontWeight: FontWeight.bold,
            fontSize: fs,
            shadows: [
              Shadow(
                color: isDark
                    ? Colors.black.withValues(alpha: 0.7)
                    : scheme.surface.withValues(alpha: 0.75),
                blurRadius: 8,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BusThumbnails extends StatelessWidget {
  const _BusThumbnails({required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final double size = (0.075.w).clamp(28.0, 40.0);

    return GlassifyWidget(
      blurSigma: 8,
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(images.length, (i) {
            return Container(
              width: size,
              height: size,
              margin: EdgeInsets.only(bottom: i == images.length - 1 ? 0 : 6),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset(
                images[i],
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => ColoredBox(
                  color: scheme.surfaceContainerHighest,
                  child: Icon(
                    Icons.directions_bus,
                    color: scheme.onSurfaceVariant,
                    size: 18,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
