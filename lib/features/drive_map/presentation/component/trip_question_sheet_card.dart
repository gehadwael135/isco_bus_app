import 'package:flutter/material.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/widgets/grediant_button.dart';
import 'package:isco_bus/features/drive_map/presentation/component/trip_glass_sheet.dart';

class TripQuestionSheetCard extends StatelessWidget {
  const TripQuestionSheetCard({
    super.key,
    required this.question,
    required this.primaryLabel,
    required this.secondaryLabel,
    required this.onPrimaryTap,
    required this.onSecondaryTap,
  });

  final String question;
  final String primaryLabel;
  final String secondaryLabel;
  final VoidCallback onPrimaryTap;
  final VoidCallback onSecondaryTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return TripGlassSheet(
      padding: EdgeInsets.fromLTRB(0.06.w, 0.025.h, 0.06.w, 0.035.h),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              question,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: (0.034.w).clamp(13.0, 16.0),
                color: scheme.onSurface,
              ),
            ),
            SizedBox(height: 0.016.h),
            GrediantButton(
              width: double.infinity,
              height: (0.05.h).clamp(38.0, 48.0),
              borderRadius: 10,
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              onTap: onPrimaryTap,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  primaryLabel,
                  style: textTheme.titleMedium!.copyWith(
                    color: scheme.onPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: (0.03.w).clamp(12.0, 14.5),
                  ),
                ),
              ),
            ),
            SizedBox(height: 0.01.h),
            SizedBox(
              width: double.infinity,
              height: (0.05.h).clamp(38.0, 48.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: scheme.surfaceContainerHighest,
                  foregroundColor: scheme.onSurface,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: onSecondaryTap,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    secondaryLabel,
                    style: textTheme.bodyMedium!.copyWith(
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w600,
                      fontSize: (0.03.w).clamp(12.0, 14.5),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}