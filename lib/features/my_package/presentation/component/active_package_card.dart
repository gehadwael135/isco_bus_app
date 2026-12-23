import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';

class ActivePackageCard extends StatelessWidget {
  const ActivePackageCard({
    super.key,
    required this.packageName,
    required this.onDropdownTap,
    required this.onSubscribeAddTap,
  });

  final String packageName;
  final VoidCallback onDropdownTap;
  final VoidCallback onSubscribeAddTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    final chipColor = Theme.of(context).colorScheme.surface;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 0.04.w,
        vertical: 0.016.h,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFE30613), 
            Color(0xFF3A1A1A), 
          ],
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: onDropdownTap,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    packageName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleLarge!.copyWith(
                      color: onPrimary,
                      fontWeight: FontWeight.w800,
                      fontStyle: FontStyle.italic,
                      fontSize: (0.05.w).clamp(17.0, 23.0),
                    ),
                  ),
                ),
                SizedBox(width: 0.02.w),
                Icon(
                  Icons.keyboard_arrow_down,
                  color: onPrimary,
                  size: (0.06.w).clamp(22.0, 28.0),
                ),
              ],
            ),
          ),
          SizedBox(height: 0.008.h),
          GestureDetector(
            onTap: onSubscribeAddTap,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: (0.035.w).clamp(12.0, 16.0),
                vertical: (0.006.h).clamp(4.0, 7.0),
              ),
              decoration: BoxDecoration(
                color: chipColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                context.l10n.subscribeAdd,
                maxLines: 1,
                softWrap: false,
                style: textTheme.labelMedium!.copyWith(
                  color: const Color(0xFFE30613),
                  fontWeight: FontWeight.w500,
                  fontSize: (0.03.w).clamp(10.5, 13.0),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}