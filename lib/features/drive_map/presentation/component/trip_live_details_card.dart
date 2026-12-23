import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/theme/app_colors.dart';
import 'package:isco_bus/features/drive_map/presentation/component/trip_glass_sheet.dart';

class TripLiveDetailsCard extends StatelessWidget {
  const TripLiveDetailsCard({
    super.key,
    required this.locationTitle,
    required this.subtitleLabel,
    required this.etaText,
    required this.busName,
    required this.driverName,
    required this.codeNumber,
    required this.onTapNext,
  });

  final String locationTitle;
  final String subtitleLabel;
  final String etaText;
  final String busName;
  final String driverName;
  final String codeNumber;
  final VoidCallback onTapNext;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTapNext,
      child: TripGlassSheet(
        padding: EdgeInsets.fromLTRB(0.06.w, 0.022.h, 0.06.w, 0.03.h),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                locationTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: (0.03.w).clamp(12.0, 15.0),
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 0.003.h),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '$subtitleLabel ',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                    TextSpan(
                      text: etaText,
                      style: const TextStyle(
                        color: Color(0xFFE30613),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall!.copyWith(
                  fontSize: (0.024.w).clamp(9.5, 12.0),
                ),
              ),
              SizedBox(height: 0.014.h),
              _InfoItem(label: 'Bus', value: busName),
              SizedBox(height: 0.008.h),
              _InfoItem(label: 'Driver Name', value: driverName),
              SizedBox(height: 0.008.h),
              _InfoItem(label: 'Number of Passenger', value: codeNumber),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  const _InfoItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: textTheme.labelSmall!.copyWith(
            color: Colors.grey.shade500,
            fontSize: (0.022.w).clamp(8.5, 10.5),
          ),
        ),
        SizedBox(height: 0.002.h),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textTheme.bodyMedium!.copyWith(
            color: Colors.black87,
            fontWeight: FontWeight.w500,
            fontSize: (0.028.w).clamp(10.5, 13.0),
          ),
        ),
      ],
    );
  }
}