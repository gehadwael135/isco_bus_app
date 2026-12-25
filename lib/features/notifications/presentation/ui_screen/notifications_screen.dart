import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/widgets/app_page.dart';
import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/features/notifications/presentation/controller/cubit/notifications_cubit.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (_) => NotificationsCubit()..load(),
      child: BlocBuilder<NotificationsCubit, NotificationsState>(
        builder: (context, state) {
          final cubit = context.read<NotificationsCubit>();
          return AppPage(title: l10n.notificationsTitle, children: [
            if (state.items.isEmpty) InfoCard(title: l10n.emptyList),
            for (final item in state.items) InfoCard(title: item['title'] ?? '', subtitle: item['subtitle']),
          ]);
        },
      ),
    );
  }
}
