import 'package:flutter/material.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/theme/app_colors.dart';
import 'package:isco_bus/core/widgets/grediant_button.dart';
import 'package:isco_bus/features/drive_map/presentation/component/trip_glass_sheet.dart';

class SelectBusSheetCard extends StatelessWidget {
  const SelectBusSheetCard({
    super.key,
    required this.buses,
    required this.selectedIndex,
    required this.onBusSelected,
    required this.onConfirmSelection,
  });

  final List buses;
  final int selectedIndex;
  final ValueChanged<int> onBusSelected;
  final VoidCallback onConfirmSelection;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final double thumb = (0.07.w).clamp(26.0, 34.0);

    return TripGlassSheet(
      padding: EdgeInsets.fromLTRB(0.05.w, 0.02.h, 0.05.w, 0.03.h),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Select bus',
                  style: textTheme.titleSmall!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: (0.032.w).clamp(12.0, 15.0),
                    color: Colors.black,
                  ),
                ),
                SizedBox(width: 0.015.w),
                Icon(
                  Icons.info_outline,
                  size: (0.035.w).clamp(13.0, 16.0),
                  color: Colors.black87,
                ),
              ],
            ),
            SizedBox(height: 0.01.h),
            ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: (0.24.h).clamp(150.0, 230.0),
              ),
              child: ListView.separated(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: const BouncingScrollPhysics(),
                itemCount: buses.length,
                separatorBuilder: (_, __) => SizedBox(height: 0.007.h),
                itemBuilder: (context, index) {
                  final bus = buses[index];
                  final bool isSelected = index == selectedIndex;

                  return GestureDetector(
                    onTap: () => onBusSelected(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: EdgeInsets.symmetric(
                        horizontal: 0.025.w,
                        vertical: 0.006.h,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white
                            : Colors.black.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primaryLightRed
                              : Colors.black.withValues(alpha: 0.08),
                        ),
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: thumb,
                            height: thumb,
                            child: Image.asset(
                              bus['image']!,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) =>
                                  Icon(
                                Icons.directions_bus,
                                color: AppColors.primaryLightRed,
                                size: thumb * 0.8,
                              ),
                            ),
                          ),
                          SizedBox(width: 0.025.w),
                          Expanded(
                            child: Text(
                              bus['name']!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodyMedium!.copyWith(
                                fontWeight: isSelected
                                    ? FontWeight.w800
                                    : FontWeight.w500,
                                fontSize: (0.028.w).clamp(10.5, 13.0),
                                color: isSelected
                                    ? AppColors.primaryLightRed
                                    : Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 0.014.h),
            GrediantButton(
              width: double.infinity,
              height: (0.05.h).clamp(38.0, 48.0),
              borderRadius: 10,
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              onTap: onConfirmSelection,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'Select',
                  style: textTheme.titleMedium!.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: (0.03.w).clamp(12.0, 14.5),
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