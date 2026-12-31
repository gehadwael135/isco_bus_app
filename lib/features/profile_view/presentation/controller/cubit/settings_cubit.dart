import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';

part 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(SettingsInitial());

  bool pushNotification = false;
  bool location = true;

  void togglePushNotification(bool value) {
    pushNotification = value;
    emit(SettingsPushNotification());
  }

  void toggleLocation(bool value) {
    location = value;
    emit(SettingsLocation());
  }

  List<Map<String, dynamic>> helpCategoriesFor(AppLocalizations l10n) => [
        {
          'icon': Icons.grid_view_rounded,
          'color': Colors.blue,
          'title': l10n.helpGeneral,
          'subtitle': l10n.helpGeneralSubtitle,
          'onTap': () {
            print("General");
          },
        },
        {
          'icon': Icons.monetization_on_outlined,
          'color': Colors.orange,
          'title': l10n.helpPackages,
          'subtitle': l10n.helpPackagesSubtitle,
          'onTap': () {
            print("Packages");
          },
        },
        {
          'icon': Icons.account_balance_wallet_outlined,
          'color': Colors.redAccent,
          'title': l10n.helpWallet,
          'subtitle': l10n.helpWalletSubtitle,
          'onTap': () {
            print("wallet");
          },
        },
        {
          'icon': Icons.person_outline_rounded,
          'color': Colors.lightBlue,
          'title': l10n.helpAgents,
          'subtitle': l10n.helpAgentsSubtitle,
          'onTap': () {
            print("agents");
          },
        },
      ];

  final List<Map<String, dynamic>> ridesList = [
    {
      'rideId': '888333777',
      'busName': 'Iscobus Red',
      'date': 'Today',
      'statusText': 'Is Complete',
      'statusColor': const Color(0xFFB71C1C),
      'busImage': 'assets/images/red_bus_rear_2.png',
    },
    {
      'rideId': '518333268',
      'busName': 'Iscobus Gold',
      'date': 'Tuesday/2/2025',
      'statusText': 'Is Complete',
      'statusColor': const Color(0xFFC5A059),
      'busImage': 'assets/images/gold_bus_rear_2.png',
    },
    {
      'rideId': '208333214',
      'busName': 'Iscobus Gray',
      'date': 'Monday/2/2025',
      'statusText': 'Is Complete',
      'statusColor': Colors.grey.shade500,
      'busImage': 'assets/images/white_bus_rear_2.png',
    },
    {
      'rideId': '548333551',
      'busName': 'Iscobus Red',
      'date': 'Sunday/2/2025',
      'statusText': 'Is Complete',
      'statusColor': const Color(0xFFB71C1C),
      'busImage': 'assets/images/red_bus_rear_2.png',
    },
    {
      'rideId': '328333214',
      'busName': 'Iscobus Gold',
      'date': 'Thursday/2/2025',
      'statusText': 'Is Complete',
      'statusColor': const Color(0xFFC5A059),
      'busImage': 'assets/images/gold_bus_rear_2.png',
    },
  ];

  String? selectedDeleteReason;

  void selectDeleteReason(String reason) {
    selectedDeleteReason = reason;
    emit(SettingsLanguageChangedState());
  }
}
