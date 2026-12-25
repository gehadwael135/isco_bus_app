import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:isco_bus/features/qr_view/presentation/ui/qr_view_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/theme/app_colors.dart';
import 'package:isco_bus/core/widgets/grediant_button.dart';
import 'package:isco_bus/features/request_line/presentation/component/request_line_header_banner.dart';
import 'package:isco_bus/features/request_line/presentation/component/trip_time_rating_row.dart';
import 'package:isco_bus/features/request_line/presentation/controller/cubit/request_line_cubit.dart';

class RequestLineScreen extends StatelessWidget {
  const RequestLineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return BlocProvider(
      create: (context) => RequestLineCubit(),
      child: Scaffold(
        backgroundColor: scheme.surface,
        body: BlocBuilder<RequestLineCubit, RequestLineState>(
          builder: (context, state) {
            final cubit = context.read<RequestLineCubit>();

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Stack(
                children: [
                  RequestLineHeaderBanner(
                    onBack: () => Navigator.pop(context),
                    busBadges: cubit.busBadges,
                  ),
                  Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: 600,
                        minHeight: MediaQuery.of(context).size.height,
                      ),
                      child: Container(
                        margin: EdgeInsets.only(
                          top: (0.44.h).clamp(290.0, 430.0),
                        ),
                        padding: EdgeInsets.fromLTRB(
                          0.07.w,
                          0.03.h,
                          0.07.w,
                          0.05.h,
                        ),
                        decoration: BoxDecoration(
                          color: scheme.surface,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(32),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              cubit.universityTitleFor(l10n),
                              style: textTheme.headlineMedium!.copyWith(
                                fontWeight: FontWeight.w800,
                                fontSize: (0.06.w).clamp(21.0, 28.0),
                                color: scheme.onSurface,
                                height: 1.2,
                              ),
                            ),
                            SizedBox(height: 0.02.h),
                            Text(
                              l10n.overview,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.titleSmall!.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: (0.032.w).clamp(12.0, 15.0),
                                color: AppColors.primaryLightRed,
                              ),
                            ),
                            SizedBox(height: 0.018.h),
                            TripTimeRatingRow(
                              time: state.selectedTime,
                              ratingText: cubit.ratingTextFor(l10n),
                              onTimeTap: () =>
                                  _showTimePickerSheet(context, cubit),
                            ),
                            SizedBox(height: 0.02.h),
                            Text(
                              cubit.noteTextFor(l10n),
                              style: textTheme.bodySmall!.copyWith(
                                fontSize: (0.028.w).clamp(10.5, 13.0),
                                color: scheme.onSurfaceVariant,
                                height: 1.5,
                              ),
                            ),
                            SizedBox(height: 0.03.h),
                            GrediantButton(
                              width: double.infinity,
                              height: (0.058.h).clamp(44.0, 56.0),
                              borderRadius: 12,
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              onTap: () {
                                cubit.requestToday();
                                push(context, const QrViewScreen());
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      l10n.tripRequestSent(state.selectedTime),
                                    ),
                                  ),
                                );
                              },
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  state.isRequestedToday
                                      ? l10n.requestedToday
                                      : l10n.requestToday,
                                  maxLines: 1,
                                  style: textTheme.titleMedium!.copyWith(
                                    color: scheme.onPrimary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: (0.034.w).clamp(13.0, 16.0),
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

  void _showTimePickerSheet(BuildContext context, RequestLineCubit cubit) {
    final l10n = context.l10n;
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
                  l10n.selectTripTime,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                ),
                SizedBox(height: 0.015.h),
                ...cubit.availableTimes.map((time) {
                  final bool isSelected = cubit.state.selectedTime == time;
                  return ListTile(
                    title: Text(
                      time,
                      style: TextStyle(
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    trailing: isSelected
                        ? const Icon(
                            Icons.check_circle,
                            color: AppColors.primaryLightRed,
                          )
                        : null,
                    onTap: () {
                      cubit.selectTime(time);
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
