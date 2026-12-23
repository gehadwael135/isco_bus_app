import 'package:flutter/material.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/theme/app_colors.dart';
import 'package:isco_bus/core/widgets/grediant_button.dart';

class TermSelectorRow extends StatelessWidget {
  const TermSelectorRow({
    super.key,
    required this.terms,
    required this.selectedIndex,
    required this.onSelect,
  });

  final List<String> terms;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final double chipHeight = (0.04.h).clamp(28.0, 38.0);
    final double fontSize = (0.03.w).clamp(10.5, 13.0);

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 0.025.w,
      runSpacing: 0.01.h,
      children: List.generate(terms.length, (index) {
        final bool isSelected = index == selectedIndex;
        final String label = terms[index];

        if (isSelected) {
          return GrediantButton(
            width: (0.2.w).clamp(78.0, 122.0),
            height: chipHeight,
            borderRadius: 20,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            onTap: () => onSelect(index),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 0.02.w),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  softWrap: false,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: fontSize,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        }

        return GestureDetector(
          onTap: () => onSelect(index),
          child: Container(
            width: (0.2.w).clamp(78.0, 122.0),
            height: chipHeight,
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 0.02.w),
            decoration: BoxDecoration(
              color: AppColors.darkGray,
              borderRadius: BorderRadius.circular(20),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                maxLines: 1,
                softWrap: false,
                style: TextStyle(
                  color: AppColors.lightGray,
                  fontSize: fontSize,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}