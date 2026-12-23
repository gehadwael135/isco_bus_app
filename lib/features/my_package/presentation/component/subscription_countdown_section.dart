import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';

class SubscriptionCountdownSection extends StatelessWidget {
  const SubscriptionCountdownSection({
    super.key,
    required this.days,
    required this.hours,
    required this.minutes,
    required this.seconds,
  });

  final int days;
  final int hours;
  final int minutes;
  final int seconds;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Column(
      children: [
        Text(
          l10n.countdownExpiring,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: textTheme.bodySmall!.copyWith(
            color: onSurface,
            fontSize: (0.031.w).clamp(11.0, 13.5),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 0.008.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CountdownUnit(value: '$days', label: l10n.daysLabel),
            CountdownUnit(value: '$hours', label: l10n.hoursLabel),
            CountdownUnit(value: '$minutes', label: l10n.minutesLabel),
            CountdownUnit(value: '$seconds', label: l10n.secondsLabel),
          ],
        ),
      ],
    );
  }
}

class CountdownUnit extends StatelessWidget {
  const CountdownUnit({super.key, required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, -0.4),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          ),
          child: Text(
            value,
            key: ValueKey(value),
            style: textTheme.headlineSmall!.copyWith(
              color: onSurface,
              fontWeight: FontWeight.w500,
              fontSize: (0.07.w).clamp(24.0, 32.0),
              height: 1.1,
            ),
          ),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            maxLines: 1,
            style: textTheme.labelSmall!.copyWith(
              color: onSurface,
              fontSize: (0.026.w).clamp(9.0, 11.5),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}