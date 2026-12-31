import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/theme/app_colors.dart';
import 'package:isco_bus/core/widgets/grediant_button.dart';
import 'package:isco_bus/features/subscribe_now/presentation/component/package_buses_banner.dart';
import 'package:isco_bus/features/subscribe_now/presentation/component/term_selector_row.dart';
import 'package:isco_bus/features/subscribe_now/presentation/controller/cubit/package_cubit.dart';
import 'package:isco_bus/features/subscribe_now/presentation/ui_screen/details_package_screen.dart';

class SubscribeNowScreen extends StatelessWidget {
  const SubscribeNowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return BlocProvider(
      create: (context) => PackageCubit(),
      child: Scaffold(
        backgroundColor: scheme.surface,
        body: BlocBuilder<PackageCubit, PackageState>(
          builder: (context, state) {
            final cubit = context.read<PackageCubit>();
            final bool isBookingReady = state.isTermSelected;

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.only(bottom: 0.035.h),
              child: Column(
                children: [
                  PackageBusesBanner(
                    onBack: () => Navigator.pop(context),
                  ),
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 600),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 0.06.w),
                        child: Column(
                          children: [
                            SizedBox(height: 0.025.h),
                            Text(
                              l10n.subscribeWord,
                              textAlign: TextAlign.center,
                              style: textTheme.headlineSmall!.copyWith(
                                fontWeight: FontWeight.w900,
                                fontSize: (0.06.w).clamp(20.0, 26.0),
                                color: AppColors.primaryLightRed,
                                letterSpacing: 0.5,
                              ),
                            ),
                            Text(
                              l10n.nowWord,
                              textAlign: TextAlign.center,
                              style: textTheme.titleLarge!.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: (0.048.w).clamp(17.0, 22.0),
                                color: AppColors.primaryLightRed,
                              ),
                            ),
                            SizedBox(height: 0.018.h),
                            TermSelectorRow(
                              terms: cubit.termsFor(l10n),
                              selectedIndex: state.selectedTermIndex,
                              onSelect: cubit.selectTerm,
                            ),
                            SizedBox(height: 0.025.h),
                           SizedBox(width: 0.9.w,
                            child: Image.asset("assets/images/university_logos.png",fit: BoxFit.fill,)),
                            SizedBox(height: 0.023.h),
                            Text(
                              l10n.iscobusArrivalUniversities,
                              textAlign: TextAlign.center,
                              style: textTheme.bodyMedium!.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: (0.036.w).clamp(13.0, 16.0),
                                color: scheme.onSurface,
                              ),
                            ),
                            SizedBox(height: 0.012.h),
                            Text(
                              l10n.packageChooseNote,
                              textAlign: TextAlign.center,
                              style: textTheme.bodySmall!.copyWith(
                                fontSize: (0.031.w).clamp(11.0, 13.5),
                                color: scheme.onSurfaceVariant,
                                height: 1.4,
                              ),
                            ),
                            SizedBox(height: 0.03.h),
                            isBookingReady
                                ? GrediantButton(
                                    width: (0.42.w).clamp(140.0, 210.0),
                                    height: (0.055.h).clamp(40.0, 52.0),
                                    borderRadius: 12,
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => BlocProvider.value(
                                            value: cubit,
                                            child: const DetailsPackageScreen(),
                                          ),
                                        ),
                                      );
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                            l10n.booking,
                                            maxLines: 1,
                                            style: textTheme.titleMedium!
                                                .copyWith(
                                              color: scheme.onPrimary,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 0.02.w),
                                        Icon(
                                          Icons.play_arrow,
                                          color: scheme.onPrimary,
                                          size: (0.04.w).clamp(15.0, 20.0),
                                        ),
                                      ],
                                    ),
                                  )
                                : SizedBox(
                                    width: (0.42.w).clamp(140.0, 210.0),
                                    height: (0.055.h).clamp(40.0, 52.0),
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            const Color(0xFF4A4A4A),
                                        foregroundColor: scheme.onPrimary,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                      ),
                                      onPressed: () {
                                        cubit.selectTerm(0);
                                      },
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          l10n.selectPackage,
                                          maxLines: 1,
                                          style: textTheme.bodyMedium!.copyWith(
                                            color: scheme.onPrimary,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class UniversitiesLogosRow {
}