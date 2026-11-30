import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/localization/cubit/locale_cubit.dart';
import 'package:isco_bus/core/localization/widgets/language_sheet.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/widgets/glassify_widget.dart';
import 'package:isco_bus/features/profile_view/presentation/component/custom_gradient_switch.dart';
import 'package:isco_bus/features/profile_view/presentation/component/setting_component.dart';
import 'package:isco_bus/features/profile_view/presentation/controller/cubit/settings_cubit.dart';

class Setting extends StatelessWidget {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final outlineColor = Theme.of(context).colorScheme.outline;

    return BlocProvider(
      create: (context) => SettingsCubit(),
      child: Scaffold(
        body: BlocConsumer<SettingsCubit, SettingsState>(
          listener: (context, state) {},
          builder: (context, state) {
            final cubit = context.read<SettingsCubit>();
            final l10n = context.l10n;
            final locale = context.watch<LocaleCubit>().state;
            return SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 650),
                  child: SingleChildScrollView(
                    padding: EdgeInsets.only(bottom: 0.04.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 0.02.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 0.03.w),
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () => Navigator.pop(context),
                                icon: Icon(
                                  Icons.arrow_back_ios,
                                  size: (0.045.w).clamp(16.0, 22.0),
                                ),
                              ),
                              Expanded(
                                child: Center(
                                  child: Text(
                                    l10n.settings,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: textTheme.bodyLarge!.copyWith(
                                      fontWeight: FontWeight.bold,
                                      fontSize: (0.042.w).clamp(15.0, 19.0),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: (0.11.w).clamp(40.0, 56.0)),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.only(
                            start: 0.06.w,
                            end: 0.06.w,
                            top: 0.03.h,
                            bottom: 0.01.h,
                          ),
                          child: Text(
                            l10n.profileSection,
                            style: textTheme.bodySmall!.copyWith(
                              color: outlineColor,
                              fontWeight: FontWeight.w600,
                              fontSize: (0.032.w).clamp(11.5, 14.0),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 0.05.w,
                            vertical: 0.015.h,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  l10n.pushNotification,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: textTheme.bodyLarge!.copyWith(
                                    fontWeight: FontWeight.bold,
                                    fontSize: (0.04.w).clamp(14.5, 18.0),
                                  ),
                                ),
                              ),
                              SizedBox(width: 0.03.w),
                              CustomGradientSwitch(
                                value: cubit.pushNotification,
                                onChanged: (value) {
                                  cubit.togglePushNotification(value);
                                },
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 0.05.w,
                            vertical: 0.015.h,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  l10n.location,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: textTheme.bodyLarge!.copyWith(
                                    fontWeight: FontWeight.bold,
                                    fontSize: (0.04.w).clamp(14.5, 18.0),
                                  ),
                                ),
                              ),
                              SizedBox(width: 0.03.w),
                              CustomGradientSwitch(
                                value: cubit.location,
                                onChanged: (value) {
                                  cubit.toggleLocation(value);
                                },
                              ),
                            ],
                          ),
                        ),
                        SettingComponent(
                          title: l10n.language,
                          trailing: locale.languageCode == 'ar'
                              ? l10n.arabicEg
                              : l10n.englishUs,
                          onTap: () => showLanguageSheet(context),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.only(
                            start: 0.06.w,
                            end: 0.06.w,
                            top: 0.03.h,
                            bottom: 0.01.h,
                          ),
                          child: Text(
                            l10n.otherSection,
                            style: textTheme.bodySmall!.copyWith(
                              color: outlineColor,
                              fontWeight: FontWeight.w600,
                              fontSize: (0.032.w).clamp(11.5, 14.0),
                            ),
                          ),
                        ),
                        SettingComponent(
                          title: l10n.aboutIscobus,
                          onTap: () {
                            showGlassPopup(
                              context,
                              title: l10n.aboutIscobus,
                              content: l10n.aboutIscobusContent,
                            );
                          },
                        ),
                        SettingComponent(
                          title: l10n.privacyPolicy,
                          onTap: () {
                            showGlassPopup(
                              context,
                              title: l10n.privacyPolicy,
                              content: l10n.privacyPolicyContent,
                            );
                          },
                        ),
                        SettingComponent(
                          title: l10n.termsAndConditions,
                          onTap: () {
                            showGlassPopup(
                              context,
                              title: l10n.termsAndConditions,
                              content: l10n.termsAndConditionsContent,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void showGlassPopup(
    BuildContext context, {
    required String title,
    required String content,
  }) {
    final textTheme = Theme.of(context).textTheme;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      showDragHandle: false,
      builder: (context) => ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        child: GlassifyWidget(
          width: double.infinity,
          height: (0.48.h).clamp(320.0, 520.0),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 0.05.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 0.012.h),
                Center(
                  child: Container(
                    width: (0.12.w).clamp(40.0, 64.0),
                    height: (0.006.h).clamp(4.0, 7.0),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                SizedBox(height: 0.02.h),
                Text(
                  title,
                  style: textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: (0.04.w).clamp(14.5, 18.0),
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: 0.015.h),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: SizedBox(
                      width: double.infinity,
                      child: GlassifyWidget(
                        child: Padding(
                          padding: EdgeInsets.all(0.03.w),
                          child: Text(
                            content,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onSurface,
                              fontSize: (0.034.w).clamp(12.0, 15.0),
                              height: 1.45,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 0.02.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}