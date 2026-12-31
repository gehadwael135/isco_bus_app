import 'package:flutter/material.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/theme/app_colors.dart';

class PackageBusesBanner extends StatelessWidget {
  const PackageBusesBanner({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: (0.5.h).clamp(210.0, 340.0),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/isco_bus_fleet.png',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: Colors.black87,
              child: const Center(
                child: Icon(
                  Icons.directions_bus,
                  color: Colors.white54,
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
                padding: EdgeInsetsDirectional.only(start: 0.03.w, top: 0.001.h),
                child: IconButton(
                  onPressed: onBack,
                  icon: Icon(
                    Icons.arrow_left_sharp,
                    color: AppColors.primaryLightRed,
                    size: (0.4.w).clamp(20.0, 37.0),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
