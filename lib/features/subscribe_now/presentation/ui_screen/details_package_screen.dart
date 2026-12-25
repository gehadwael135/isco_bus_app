import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:isco_bus/features/subscribe_now/presentation/ui_screen/checkout_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/widgets/grediant_button.dart';

import 'package:isco_bus/features/subscribe_now/presentation/component/bus_seats_grid.dart';
import 'package:isco_bus/features/subscribe_now/presentation/controller/cubit/package_cubit.dart';

class DetailsPackageScreen extends StatelessWidget {
  const DetailsPackageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: scheme.surface,
      body: BlocBuilder<PackageCubit, PackageState>(
        builder: (context, state) {
          final cubit = context.read<PackageCubit>();

          return SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: 0.06.w,
                    vertical: 0.02.h,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: Transform.flip(
  flipX: Directionality.of(context) == TextDirection.rtl,
  child: Icon(
    Icons.arrow_back,
    size: (0.055.w).clamp(20.0, 26.0),
    color: scheme.onSurface,
  ),
),
                          ),
                          Expanded(
                            child: Center(
                              child: Text(
                                l10n.detailsPackage,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.titleLarge!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: (0.045.w).clamp(17.0, 22.0),
                                  color: scheme.onSurface,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: (0.11.w).clamp(40.0, 56.0)),
                        ],
                      ),
                      SizedBox(height: 0.015.h),
                      BusSeatsGrid(
                        seatCodes: cubit.seatCodes,
                        selectedSeat: state.selectedSeat,
                        onSeatTap: cubit.toggleSeat,
                      ),
                      SizedBox(height: 0.03.h),
                      Text(
                        l10n.unlimitedTrips,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: (0.04.w).clamp(15.0, 18.0),
                          color: scheme.onSurface,
                        ),
                      ),
                      SizedBox(height: 0.01.h),
                      Text(
                        l10n.packageStudentNote,
                        textAlign: TextAlign.center,
                        style: textTheme.bodySmall!.copyWith(
                          fontSize: (0.031.w).clamp(11.0, 13.5),
                          color: scheme.onSurfaceVariant,
                          height: 1.4,
                        ),
                      ),
                      SizedBox(height: 0.03.h),
                      GrediantButton(
                        width: (0.42.w).clamp(140.0, 210.0),
                        height: (0.055.h).clamp(40.0, 52.0),
                        borderRadius: 12,
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        onTap: () {
                          final seat = state.selectedSeat;
                          if (seat == null) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.selectSeatFirst)));
                            return;
                          }
                          push(context, CheckoutScreen(term: state.selectedTermIndex, seat: seat));
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                l10n.checkout,
                                maxLines: 1,
                                style: textTheme.titleMedium!.copyWith(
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
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}