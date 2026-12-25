import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:isco_bus/features/my_package/presentation/component/package_labels.dart';
import 'package:isco_bus/features/my_package/presentation/ui_screen/my_packages_screen.dart';
import 'package:isco_bus/features/subscribe_now/presentation/ui_screen/subscribe_now_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/theme/app_colors.dart';
import 'package:isco_bus/features/my_package/presentation/component/active_package_card.dart';
import 'package:isco_bus/features/my_package/presentation/component/package_details_section.dart';
import 'package:isco_bus/features/my_package/presentation/component/subscription_countdown_section.dart';
import 'package:isco_bus/features/my_package/presentation/controller/cubit/my_package_cubit.dart';

class MyPackageScreen extends StatelessWidget {
  const MyPackageScreen({super.key, this.term});
  final int? term;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return BlocProvider(
      create: (context) => MyPackageCubit(term: term),
      child: Scaffold(
        backgroundColor: scheme.surface,
        body: BlocBuilder<MyPackageCubit, MyPackageState>(
          builder: (context, state) {
            final cubit = context.read<MyPackageCubit>();
            final package = state.selected;
            if (package == null) return const MyPackagesScreen();

            return SafeArea(
              bottom: false,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 0.03.w,
                          vertical: 0.006.h,
                        ),
                        child: Row(
                          children: [
                            IconButton(
  onPressed: () => Navigator.pop(context),
  icon: Transform.flip(
    flipX: Directionality.of(context) == TextDirection.rtl,
    child: Icon(
      Icons.arrow_back_ios_new,
      size: (0.045.w).clamp(16.0, 22.0),
      color: scheme.onSurface,
    ),
  ),
),
                            Expanded(
                              child: Text(
                                l10n.myPackage,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.titleLarge!.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontStyle: FontStyle.italic,
                                  fontSize: (0.045.w).clamp(16.5, 21.0),
                                  color: scheme.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(
                        height: 1,
                        thickness: 0.6,
                        color: scheme.outline,
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Column(
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 0.04.w,
                                ),
                                child: Column(
                                  children: [
                                    SizedBox(height: 0.015.h),
                                    ActivePackageCard(
                                      packageName: termLabel(l10n, package.term),
                                      onDropdownTap: () =>
                                          showPackagePickerSheet(
                                        context,
                                        cubit,
                                      ),
                                      onSubscribeAddTap: () => push(context, SubscribeNowScreen()),
                                    ),
                                    SizedBox(height: 0.018.h),
                                    SubscriptionCountdownSection(
                                      days: state.days,
                                      hours: state.hours,
                                      minutes: state.minutes,
                                      seconds: state.seconds,
                                    ),
                                    SizedBox(height: 0.018.h),
                                    PackageDetailsCard(
                                      startDate: dateLabel(package.start),
                                        endDateText: '${l10n.endDate}: ${dateLabel(package.end)}',
                                        cashText: l10n.cashAmount('4750'),
                                        methodText: [l10n.payWallet, l10n.payCard, l10n.payCash][package.method],
                                        totalTripsText: l10n.totalTripsUnlimited,
                                        seatText: '${l10n.seatLabel}: ${package.seat}',
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 0.02.h),
                              const BusTopViewSection(),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void showPackagePickerSheet(BuildContext context, MyPackageCubit cubit) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 0.05.w,
              vertical: 0.025.h,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.selectPackage,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: scheme.onSurface,
                      ),
                ),
                SizedBox(height: 0.012.h),
                ...cubit.packages.map((pkg) {
                  final bool isSelected =
                      cubit.state.selected?.term == pkg.term;
                  return ListTile(
                    title: Text(
                      termLabel(l10n, pkg.term),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                        color: scheme.onSurface,
                      ),
                    ),
                    trailing: isSelected
                        ? const Icon(
                            Icons.check_circle,
                            color: AppColors.primaryLightRed,
                          )
                        : null,
                    onTap: () {
                      cubit.select(pkg);
                      Navigator.pop(sheetContext);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }
}
