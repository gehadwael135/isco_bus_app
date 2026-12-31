import 'package:flutter/material.dart';
import 'package:isco_bus/core/network/local/session.dart';
import 'package:isco_bus/features/supervisor/presentation/ui_screen/supervisor_home_screen.dart';
import 'package:isco_bus/features/bottom_navigation/presentation/ui_screen/bottom_navigation_view.dart';

void goHome(BuildContext context) => Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => Session.isSupervisor ? const SupervisorHomeScreen() : const BottomNavigationView(),
      ),
      (route) => false,
    );

Future<T?> push<T>(BuildContext context, Widget screen) =>
    Navigator.of(context).push<T>(MaterialPageRoute(builder: (_) => screen));
