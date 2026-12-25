import 'package:isco_bus/core/widgets/not_subscribed.dart';
import 'package:isco_bus/features/my_package/presentation/ui_screen/my_packages_screen.dart';
import 'package:isco_bus/features/profile_view/presentation/controller/cubit/profile_cubit.dart';
import 'package:isco_bus/features/profile_view/presentation/component/profile_avatar.dart';
import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:isco_bus/features/profile_view/presentation/ui/my_rides_screen.dart';
import 'package:isco_bus/features/cashback/presentation/ui_screen/cashback_screen.dart';
import 'package:isco_bus/features/request_city/presentation/ui_screen/request_city_screen.dart';
import 'package:isco_bus/features/faq/presentation/ui_screen/faq_screen.dart';
import 'package:isco_bus/features/call_us/presentation/ui_screen/call_us_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/localization/widgets/language_sheet.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/theme/app_colors.dart';
import 'package:isco_bus/core/theme/cubit/theme_cubit.dart';
import 'package:isco_bus/core/widgets/glassify_widget.dart';
import 'package:isco_bus/features/drive_map/presentation/ui_screen/drive_map_screen.dart';
import 'package:isco_bus/features/request_line/presentation/ui_screen/request_line_screen.dart';

class CustomDrawer extends StatelessWidget {
  final VoidCallback onClose;
  final ValueChanged<int> onItemTap;
  final int selectedIndex;

  const CustomDrawer({
    super.key,
    required this.onClose,
    required this.onItemTap,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final themeMode = context.watch<ThemeCubit>().state;
    final isLight = themeMode == ThemeMode.light;
    final isDark = themeMode == ThemeMode.dark;
    final drawerWidth = (0.75.w).clamp(245.0, 360.0);
    final headerCardWidth = (drawerWidth - (0.08.w)).clamp(210.0, 320.0);
    final avatarRadius = (0.06.w).clamp(20.0, 30.0);
    final callCardWidth = (drawerWidth - (0.10.w)).clamp(200.0, 310.0);

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: drawerWidth),
      child: SizedBox(
        width: drawerWidth,
        height: double.infinity,
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: isRtl ? const Radius.circular(30) : Radius.zero,
            bottomLeft: isRtl ? const Radius.circular(30) : Radius.zero,
            topRight: isRtl ? Radius.zero : const Radius.circular(30),
            bottomRight: isRtl ? Radius.zero : const Radius.circular(30),
          ),
          child: GlassifyWidget(
            blurSigma: 5.7,
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.03.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 0.015.h),
                    Center(
                      child: SizedBox(
                        width: headerCardWidth,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: GlassifyWidget(
                            blurSigma: 7,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 0.03.w,
                                vertical: 0.012.h,
                              ),
                              child: Row(
                                children: [
                                  ProfileAvatar(radius: avatarRadius),
                                  SizedBox(width: 0.03.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          context.watch<ProfileCubit>().state.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: AppColors.white,
                                            fontSize: (0.03.w).clamp(
                                              14.0,
                                              18.0,
                                            ),
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        SizedBox(height: 0.003.h),
                                        Text(
                                          l10n.student,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: isDark
                                                ? AppColors.white.withValues(
                                                    alpha: 0.7,
                                                  )
                                                : const Color(0xff3B3B3B),
                                            fontSize: (0.032.w).clamp(
                                              11.5,
                                              14.5,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 0.025.h),
                    Expanded(
                      child: ListView(
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.zero,
                        children: [
                          DrawerItem(
                            icon: Icons.home,
                            title: l10n.home,
                            onTap: () => onItemTap(2),
                            itemIndex: 2,
                            selectedIndex: selectedIndex,
                          ),
                          DrawerItem(
                            icon: Icons.map_outlined,
                            title: l10n.driveMap,
                            onTap: () {
                              if (!isSubscribed) {
                                showNotSubscribed(context);
                                return;
                              }
                                Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => DriveMapScreen(),
                                ),
                              );
                            },
                            selectedIndex: selectedIndex,
                          ),
                          DrawerItem(
                            icon: Icons.add_box_outlined,
                            title: l10n.requestLine,
                            onTap: () {
                              if (!isSubscribed) {
                                showNotSubscribed(context);
                                return;
                              }
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => RequestLineScreen(),
                                ),
                              );
                            },
                            selectedIndex: selectedIndex,
                          ),
                          DrawerItem(
                            icon: Icons.qr_code_2,
                            title: l10n.myQrCode,
                            onTap: () => onItemTap(3),
                            itemIndex: 3,
                            selectedIndex: selectedIndex,
                          ),
                          DrawerItem(
                            icon: Icons.card_membership,
                            title: l10n.myPackages,
                            onTap: () {
                                Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const MyPackagesScreen(),
                                ),
                              );
                            },
                            selectedIndex: selectedIndex,
                          ),
                          DrawerItem(
                            icon: Icons.directions_bus_outlined,
                            title: l10n.trips,
                            onTap: () => push(context, const MyRidesScreen()),
                            selectedIndex: selectedIndex,
                          ),
                          DrawerItem(
                            icon: Icons.account_balance_wallet_outlined,
                            title: l10n.myWallet,
                            onTap: () => onItemTap(1),
                            itemIndex: 1,
                            selectedIndex: selectedIndex,
                          ),
                          DrawerItem(
                            icon: Icons.local_offer_outlined,
                            title: l10n.cashback,
                            onTap: () => push(context, const CashbackScreen()),
                            selectedIndex: selectedIndex,
                          ),
                          DrawerItem(
                            icon: Icons.location_city_outlined,
                            title: l10n.requestCity,
                            onTap: () => push(context, const RequestCityScreen()),
                            selectedIndex: selectedIndex,
                          ),
                          DrawerItem(
                            icon: Icons.language,
                            title: l10n.changeLanguage,
                            onTap: () => showLanguageSheet(context),
                            selectedIndex: selectedIndex,
                          ),
                          DrawerItem(
                            icon: Icons.help_outline,
                            title: l10n.faqs,
                            onTap: () => push(context, const FaqScreen()),
                            selectedIndex: selectedIndex,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 0.015.h),
                    Center(
                      child: GestureDetector(
                        onTap: () => push(context, const CallUsScreen()),
                        child: Container(
                        width: callCardWidth,
                        padding: EdgeInsets.symmetric(
                          horizontal: 0.035.w,
                          vertical: 0.012.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.06),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.forum_outlined,
                              color: Colors.white,
                              size: (0.055.w).clamp(19.0, 25.0),
                            ),
                            SizedBox(width: 0.03.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    l10n.callUs,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: (0.036.w).clamp(13.0, 16.0),
                                    ),
                                  ),
                                  Text(
                                    l10n.callAndWhatsapp,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: Colors.white60,
                                      fontSize: (0.028.w).clamp(10.0, 12.5),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 0.02.w),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white60,
                              size: (0.036.w).clamp(13.0, 16.0),
                            ),
                          ],
                        ),
                      )),
                    ),
                    SizedBox(height: 0.02.h),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 0.01.h,
                        horizontal: 0.03.w,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: GestureDetector(
                              onTap: () =>
                                  context.read<ThemeCubit>().setLightMode(),
                              behavior: HitTestBehavior.opaque,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.wb_sunny,
                                    color: isLight
                                        ? AppColors.white
                                        : Colors.white60,
                                    size: (0.045.w).clamp(16.0, 21.0),
                                  ),
                                  SizedBox(width: 0.015.w),
                                  Flexible(
                                    child: Text(
                                      l10n.light,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: isLight
                                            ? AppColors.white
                                            : Colors.white60,
                                        fontSize: (0.034.w).clamp(12.0, 15.0),
                                        fontWeight: isLight
                                            ? FontWeight.w600
                                            : FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 0.08.w),
                          Flexible(
                            child: GestureDetector(
                              onTap: () =>
                                  context.read<ThemeCubit>().setDarkMode(),
                              behavior: HitTestBehavior.opaque,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.nightlight,
                                    color: isDark
                                        ? AppColors.white
                                        : Colors.white60,
                                    size: (0.045.w).clamp(16.0, 21.0),
                                  ),
                                  SizedBox(width: 0.015.w),
                                  Flexible(
                                    child: Text(
                                      l10n.dark,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: isDark
                                            ? AppColors.white
                                            : Colors.white60,
                                        fontSize: (0.034.w).clamp(12.0, 15.0),
                                        fontWeight: isDark
                                            ? FontWeight.w600
                                            : FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 0.02.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final int? itemIndex;
  final int selectedIndex;

  const DrawerItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.itemIndex,
    this.selectedIndex = -1,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = itemIndex != null && itemIndex == selectedIndex;

    final Widget drawerItem = ListTile(
      dense: true,
      visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
      contentPadding: EdgeInsets.symmetric(horizontal: 0.03.w),
      leading: Icon(
        icon,
        color: AppColors.white,
        size: (0.055.w).clamp(19.0, 25.0),
      ),
      title: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: AppColors.white,
          fontSize: (0.036.w).clamp(13.0, 16.0),
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 0.02.w, vertical: 0.002.h),
      child: isSelected
          ? ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: GlassifyWidget(blurSigma: 11, child: drawerItem),
            )
          : drawerItem,
    );
  }
}
