import 'package:flutter/material.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/theme/app_colors.dart';

class BusSeatsGrid extends StatelessWidget {
  const BusSeatsGrid({
    super.key,
    required this.seatCodes,
    required this.selectedSeat,
    required this.onSeatTap,
  });

  final List<String> seatCodes;
  final String? selectedSeat;
  final ValueChanged<String> onSeatTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 0.04.w, bottom: 0.015.h),
         
          child: SizedBox(width:0.07.w,height: 0.07.h,child:  Image.asset("assets/images/bus_seat.png",fit: BoxFit.contain,)),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: seatCodes.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 0.08.w,
            mainAxisSpacing: 0.015.h,
            childAspectRatio: 2,
          ),
          itemBuilder: (context, index) {
            final String code = seatCodes[index];
            final bool isSelected = selectedSeat == code;

            final scheme = Theme.of(context).colorScheme;
            return GestureDetector(
              onTap: () => onSeatTap(code),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primaryLightRed
                      : scheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    code,
                    style: TextStyle(
                      color: isSelected ? scheme.onPrimary : scheme.onSurface,
                      fontSize: (0.034.w).clamp(12.0, 15.0),
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}