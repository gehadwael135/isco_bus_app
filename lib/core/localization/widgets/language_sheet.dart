import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/localization/cubit/locale_cubit.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/theme/app_colors.dart';
import 'package:isco_bus/core/widgets/glassify_widget.dart';
import 'package:isco_bus/core/widgets/grediant_button.dart';

Future<void> showLanguageSheet(BuildContext context) {
  return showModalBottomSheet(
    showDragHandle: false,
    enableDrag: false,
    isDismissible: false,
    context: context,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) {
      return const LanguageSheet();
    },
  );
}

class LanguageSheet extends StatelessWidget {
  const LanguageSheet();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<LocaleCubit, Locale>(
      builder: (context, locale) {
        return ClipRRect(
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(18),
          ),
          child: GlassifyWidget(
            width: double.infinity,
            height: (0.45.h).clamp(310.0, 480.0),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 0.05.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 0.012.h),
                  Center(
                    child: Container(
                      width: (0.15.w).clamp(48.0, 76.0),
                      height: (0.006.h).clamp(4.0, 7.0),
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .primary
                            .withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  SizedBox(height: 0.02.h),
                  Text(
                    l10n.selectLanguage,
                    style: textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: (0.04.w).clamp(14.5, 18.0),
                      color: Theme.of(context).colorScheme.onPrimaryFixed,
                    ),
                  ),
                  SizedBox(height: 0.025.h),
                  LanguageTile(
                    label: l10n.englishUs,
                    flag: '🇺🇸',
                    selected: locale.languageCode == 'en',
                    onTap: () => context.read<LocaleCubit>().setEnglish(),
                  ),
                  SizedBox(height: 0.015.h),
                  LanguageTile(
                    label: l10n.arabicEg,
                    flag: '🇪🇬',
                    selected: locale.languageCode == 'ar',
                    onTap: () => context.read<LocaleCubit>().setArabic(),
                  ),
                  const Spacer(),
                  GrediantButton(
                    width: double.infinity,
                    height: (0.07.h).clamp(48.0, 60.0),
                    onTap: () => Navigator.pop(context),
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    borderRadius: 30,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        l10n.select,
                        style: textTheme.titleMedium!.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 0.02.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class LanguageTile extends StatelessWidget {
  const LanguageTile({
    required this.label,
    required this.flag,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String flag;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final avatarRadius = (0.04.w).clamp(13.0, 18.0);

    return GlassifyWidget(
      child: ListTile(
        dense: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 0.02.w),
        leading: CircleAvatar(
          radius: avatarRadius,
          backgroundColor: Theme.of(context).colorScheme.surface,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              flag,
              style: TextStyle(fontSize: (0.036.w).clamp(13.0, 16.0)),
            ),
          ),
        ),
        title: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onTertiaryFixed,
            fontSize: (0.034.w).clamp(12.0, 15.0),
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        trailing: selected
            ? const Icon(Icons.check_circle, color: Colors.red, size: 20)
            : null,
        onTap: onTap,
      ),
    );
  }
}
