import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/widgets/grediant_button.dart';
import 'package:isco_bus/features/bottom_navigation/presentation/ui_screen/bottom_navigation_view.dart';
import 'package:isco_bus/features/drive_map/presentation/component/select_bus_sheet_card.dart';
import 'package:isco_bus/features/drive_map/presentation/component/thank_you_ride_overlay.dart';
import 'package:isco_bus/features/drive_map/presentation/component/trip_live_details_card.dart';
import 'package:isco_bus/features/drive_map/presentation/component/trip_map_canvas.dart';
import 'package:isco_bus/features/drive_map/presentation/component/trip_question_sheet_card.dart';
import 'package:isco_bus/features/drive_map/presentation/controller/cubit/trips_cubit.dart';

class DriveMapScreen extends StatelessWidget {
  const DriveMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return BlocProvider(
      create: (context) => TripsCubit(),
      child: Scaffold(
        backgroundColor: scheme.surface,
        body: BlocBuilder<TripsCubit, TripsState>(
          builder: (context, state) {
            final cubit = context.read<TripsCubit>();
            final l10n = context.l10n;
            final currentBus = cubit.busAt(l10n, state.selectedBusIndex);

            return Stack(
              children: [
                Positioned.fill(
                  child: TripMapCanvas(
                    step: state.step,
                    onBack: () {
                      if (state.step == TripStep.initialMap) {
                        Navigator.pop(context);
                      } else {
                        cubit.resetFlow();
                      }
                    },
                    onMapTap: () {
                      if (state.step == TripStep.busComing) {
                        cubit.goToAreYouIn();
                      } else if (state.step == TripStep.onTrip) {
                        cubit.goToAreYouOff();
                      }
                    },
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: _buildBottomSection(
                      context: context,
                      cubit: cubit,
                      state: state,
                      currentBus: currentBus,
                      textTheme: textTheme,
                      l10n: l10n,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBottomSection({
    required BuildContext context,
    required TripsCubit cubit,
    required TripsState state,
    required Map<String, String> currentBus,
    required TextTheme textTheme,
    required AppLocalizations l10n,
  }) {
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    switch (state.step) {
     case TripStep.initialMap:
  return SafeArea(
    top: false,
    child: Padding(
      padding: EdgeInsets.fromLTRB(0.06.w, 0, 0.06.w, 0.025.h),
      child: GrediantButton(
        width: double.infinity,
        height: (0.05.h).clamp(38.0, 48.0),
        borderRadius: 10,
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        onTap: cubit.openSelectBusList,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            l10n.selectBus,
            maxLines: 1,
            style: textTheme.titleMedium!.copyWith(
              color: onPrimary,
              fontWeight: FontWeight.w700,
              fontSize: (0.03.w).clamp(12.0, 14.5),
            ),
          ),
        ),
      ),
    ),
  );
      case TripStep.selectingBus:
        return SelectBusSheetCard(
          buses: cubit.busesFor(l10n),
          selectedIndex: state.selectedBusIndex,
          onBusSelected: cubit.chooseBus,
          onConfirmSelection: cubit.goToConfirmBus,
        );

      case TripStep.confirmBus:
        return TripQuestionSheetCard(
          question: l10n.confirmYourBus,
          primaryLabel: l10n.confirm,
          secondaryLabel: l10n.chooseAnotherStation,
          onPrimaryTap: cubit.confirmBus,
          onSecondaryTap: cubit.openSelectBusList,
        );

      case TripStep.busComing:
        return TripLiveDetailsCard(
          locationTitle: cubit.stationFor(l10n),
          subtitleLabel: l10n.estimatedArrivedIn,
          etaText: cubit.arrivalEtaFor(l10n),
          busName: currentBus['name']!,
          driverName: currentBus['driver']!,
          codeNumber: currentBus['code']!,
          onTapNext: cubit.goToAreYouIn,
        );

      case TripStep.areYouIn:
        return TripQuestionSheetCard(
          question: l10n.areYouIn,
          primaryLabel: l10n.yes,
          secondaryLabel: l10n.no,
          onPrimaryTap: cubit.confirmBoarded,
          onSecondaryTap: cubit.confirmBus,
        );

      case TripStep.onTrip:
        return TripLiveDetailsCard(
          locationTitle: cubit.destinationFor(l10n),
          subtitleLabel: l10n.estimatedArrivedIn,
          etaText: cubit.destinationEtaFor(l10n),
          busName: currentBus['name']!,
          driverName: currentBus['driver']!,
          codeNumber: currentBus['code']!,
          onTapNext: cubit.goToAreYouOff,
        );

      case TripStep.areYouOff:
        return TripQuestionSheetCard(
          question: l10n.areYouOff,
          primaryLabel: l10n.yes,
          secondaryLabel: l10n.no,
          onPrimaryTap: cubit.confirmDroppedOff,
          onSecondaryTap: cubit.confirmBoarded,
        );

      case TripStep.thankYou:
        return ThankYouRideOverlay(
          onHomeTap: () {
            cubit.resetFlow();
            Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=> BottomNavigationView()));
          },
        );
    }
  }
}