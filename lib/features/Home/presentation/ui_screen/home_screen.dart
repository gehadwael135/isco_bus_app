import 'package:isco_bus/core/widgets/not_subscribed.dart';
import 'dart:ui';

import 'package:isco_bus/features/profile_view/presentation/controller/cubit/profile_cubit.dart';
import 'package:isco_bus/features/profile_view/presentation/component/profile_avatar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:isco_bus/features/bottom_navigation/presentation/controller/cubit/bottom_navigation_cubit.dart';
import 'package:isco_bus/features/notifications/presentation/ui_screen/notifications_screen.dart';
import 'package:isco_bus/features/drive_map/presentation/ui_screen/drive_map_screen.dart';
import 'package:isco_bus/features/request_line/presentation/ui_screen/request_line_screen.dart';
import 'package:isco_bus/features/qr_view/presentation/ui/qr_view_screen.dart';
import 'package:isco_bus/features/qr_view/presentation/controller/cubit/qr_code_cubit.dart';
import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/theme/app_colors.dart';
import 'package:isco_bus/core/widgets/grediant_button.dart';
import 'package:isco_bus/features/subscribe_now/presentation/ui_screen/subscribe_now_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const double _navBarSpace = 84;
  static const double _compactNavBarSpace = 72;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final theme = Theme.of(context);
            final l10n = context.l10n;
            final w = constraints.maxWidth;
            final h = constraints.maxHeight;
            final compact = h < 700;
            final hPad = (w * 0.06).clamp(16.0, 26.0);
            final bottomInset = MediaQuery.paddingOf(context).bottom;
            final navClearance = compact ? _compactNavBarSpace : _navBarSpace;

            return Center(
              child: SizedBox(
                width: w.clamp(0.0, 520.0),
                child: Column(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          hPad,
                          compact ? 8 : 16,
                          hPad,
                          compact ? 6 : 10,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            buildHeader(context, compact),
                            SizedBox(height: compact ? 8 : 14),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: AlignmentDirectional.centerStart,
                              child: Text(
                                l10n.homeHeadline,
                                style: theme.textTheme.displayMedium!.copyWith(
                                  fontSize: compact ? 22 : null,
                                ),
                              ),
                            ),
                            SizedBox(height: compact ? 2 : 4),
                            Text(
                              l10n.areYouGoingToday,
                              style: theme.textTheme.titleMedium!.copyWith(
                                fontSize: compact ? 14 : null,
                              ),
                            ),
                            SizedBox(height: compact ? 4 : 8),

                            Expanded(
                              child: LayoutBuilder(
                                builder: (context, imgConstraints) {
                                  final imgH = imgConstraints.maxHeight;
                                  final imgW = imgConstraints.maxWidth;

                                  return Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      Align(
                                        alignment: Alignment.topCenter,
                                        child: SizedBox(
                                          height: compact
                                              ? imgH * 0.88
                                              : imgH * 0.95,
                                          width: imgW,
                                          child: Image.asset(
                                            "assets/images/bus 1.png",
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                      if (!compact && imgH > 110)
                                        Align(
                                          alignment: Alignment.bottomCenter,
                                          child: SizedBox(
                                            height: imgH * 0.36,
                                            child: Image.asset(
                                              "assets/images/Car.png",
                                              width: (imgW * 0.68).clamp(
                                                140.0,
                                                230.0,
                                              ),
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                    ],
                                  );
                                },
                              ),
                            ),
                            SizedBox(height: compact ? 3 : 2),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: AlignmentDirectional.centerStart,
                                    child: Text(
                                      isSubscribed ? l10n.subscribeActive : l10n.noSubscribe,
                                      maxLines: 1,
                                      style: theme.textTheme.titleMedium!
                                          .copyWith(
                                            fontSize: (w * 0.042).clamp(
                                              14.0,
                                              18.0,
                                            ),
                                          ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: compact ? 12 : 16,
                                    vertical: compact ? 4 : 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.primary,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      l10n.subscribeNull,
                                      maxLines: 1,
                                      softWrap: false,
                                      style: theme.textTheme.titleMedium!
                                          .copyWith(
                                            color: theme.colorScheme.onPrimary,
                                            fontSize: compact ? 13 : null,
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.fromLTRB(
                        (w * 0.05).clamp(16.0, 24.0),
                        compact ? 14 : 20,
                        (w * 0.05).clamp(16.0, 24.0),
                        (compact ? 10 : 14) + navClearance + bottomInset,
                      ),
                      decoration: const BoxDecoration(
                        color: AppColors.darkBlack,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(32),
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          buildRoute(context, compact),
                          SizedBox(height: compact ? 10 : 16),
                          Row(
                            children: [
                              Expanded(
                                child: buildActionButton(
                                  context,
                                  "assets/images/location-location-pin-location-icon-transparent-free-png 1.png",
                                  l10n.driveMap,
                                  compact,
                                  () => isSubscribed ? push(context, DriveMapScreen()) : showNotSubscribed(context),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: buildActionButton(
                                  context,
                                  "assets/images/opop 1.png",
                                  l10n.myQrCode,
                                  compact,
                                  () => isSubscribed ? push(context, const QrViewScreen(initialMode: QrScreenMode.todayQr)) : showNotSubscribed(context),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: compact ? 8 : 12),
                          SizedBox(
                            width: double.infinity,
                            height: compact ? 42 : 48,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(10),
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => isSubscribed ? RequestLineScreen() : SubscribeNowScreen(),
                                  ),
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.primary,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      isSubscribed ? l10n.requestTomorrow : l10n.subscribeNow,
                                      maxLines: 1,
                                      style: theme.textTheme.titleMedium!
                                          .copyWith(
                                            color: AppColors.white,
                                            fontSize: compact ? 14 : null,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget buildHeader(BuildContext context, bool compact) {
    final theme = Theme.of(context);
    final double boxH = compact ? 44 : 54;
    final lightGray = theme.colorScheme.surfaceContainerHighest;

    return Row(
      children: [
        Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(27),
            onTap: () => context.read<BottomNavigationCubit>().changeIndex(4),
            child: Container(
              height: boxH,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: lightGray,
                borderRadius: BorderRadius.circular(27),
              ),
              child: Row(
                children: [
                  ProfileAvatar(radius: compact ? 15 : 19),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      context.watch<ProfileCubit>().state.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyLarge!.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: compact ? 14 : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        InkWell(
          borderRadius: BorderRadius.circular(27),
          onTap: () => push(context, const NotificationsScreen()),
          child: Container(
            width: boxH,
            height: boxH,
            decoration: BoxDecoration(
              color: lightGray,
              borderRadius: BorderRadius.circular(27),
            ),
            child: Icon(
              Icons.notifications_none_rounded,
              size: compact ? 22 : 26,
            ),
          ),
        ),
      ],
    );
  }

  Widget buildRoute(BuildContext context, bool compact) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            const SizedBox(height: 4),
            Image.asset(
              "assets/images/Group 16.png",
              width: compact ? 20 : 24,
              height: compact ? 20 : 24,
              fit: BoxFit.contain,
            ),
            Image.asset(
              "assets/images/Line 3.png",
              width: 4,
              height: compact ? 36 : 50,
              fit: BoxFit.fill,
            ),
            Image.asset(
              "assets/images/LocationMarker.png",
              width: compact ? 22 : 26,
              height: compact ? 22 : 26,
              fit: BoxFit.contain,
            ),
          ],
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            children: [
              buildPlaceRow(context, context.l10n.pickup, "Zagazig", compact),
              Padding(
                padding: EdgeInsets.symmetric(vertical: compact ? 3 : 7),
                child: Row(
                  children: [
                    const Expanded(
                      child: Divider(
                        thickness: 0.5,
                        color: AppColors.secondaryGray,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Image.asset(
                      "assets/images/Vector.png",
                      width: 18,
                      height: 18,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
              ),
              buildPlaceRow(
                context,
                context.l10n.destination,
                "Zagazig National University",
                compact,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildPlaceRow(
    BuildContext context,
    String title,
    String value,
    bool compact,
  ) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.displayMedium!.copyWith(
                  color: AppColors.white,
                  fontSize: compact ? 16 : 18,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium!.copyWith(
                  color: AppColors.secondaryGray,
                  fontSize: compact ? 12 : null,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        buildCloseButton(compact),
      ],
    );
  }

  Widget buildActionButton(
    BuildContext context,
    String icon,
    String label,
    bool compact,
    VoidCallback onTap,
  ) {
    final theme = Theme.of(context);
    return GrediantButton(
      width: double.infinity,
      height: compact ? 42 : 48,
      borderRadius: 17,
      colors: const [AppColors.darkGray, AppColors.darkBlack],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            icon,
            width: compact ? 18 : 20,
            height: compact ? 18 : 20,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                maxLines: 1,
                style: theme.textTheme.labelLarge!.copyWith(
                  color: AppColors.white,
                  fontSize: compact ? 12 : null,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCloseButton(bool compact) {
    final size = compact ? 20.0 : 24.0;
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.secondaryGray,
      ),
      child: Icon(
        Icons.close_sharp,
        color: AppColors.darkBlack,
        size: compact ? 11 : 13,
      ),
    );
  }
}
