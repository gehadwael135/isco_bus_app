import 'package:flutter/material.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/theme/app_colors.dart';
import 'package:isco_bus/core/widgets/grediant_button.dart';

class ThankYouRideOverlay extends StatelessWidget {
  const ThankYouRideOverlay({super.key, required this.onHomeTap});

  final VoidCallback onHomeTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final double iconSize = (0.26.w).clamp(90.0, 130.0);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(0.06.w, 0.12.h, 0.06.w, 0.04.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.white.withValues(alpha: 0.0),
            AppColors.white.withValues(alpha: 0.9),
            AppColors.white,
          ],
          stops: const [0.0, 0.35, 0.6],
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/route_pin.png',
              width: iconSize,
              height: iconSize,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.add_location_alt_outlined,
                size: iconSize,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 0.012.h),
            Text(
              'Thank you for ride!',
              textAlign: TextAlign.center,
              style: textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.w800,
                fontSize: (0.04.w).clamp(15.0, 19.0),
                color: Colors.black,
              ),
            ),
            SizedBox(height: 0.02.h),
            GrediantButton(
              width: double.infinity,
              height: (0.05.h).clamp(38.0, 48.0),
              borderRadius: 10,
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              onTap: onHomeTap,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.home_rounded,
                    color: AppColors.white,
                    size: (0.04.w).clamp(14.0, 18.0),
                  ),
                  SizedBox(width: 0.015.w),
                  Text(
                    'Home',
                    style: textTheme.titleMedium!.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: (0.03.w).clamp(12.0, 14.5),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}