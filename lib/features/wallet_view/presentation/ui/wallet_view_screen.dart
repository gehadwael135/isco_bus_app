import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/widgets/app_page.dart';
import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/features/wallet_view/presentation/controller/cubit/wallet_cubit.dart';

class WalletViewScreen extends StatelessWidget {
  const WalletViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (_) => WalletCubit()..load(),
      child: BlocBuilder<WalletCubit, WalletState>(
        builder: (context, state) {
          final cubit = context.read<WalletCubit>();
          return AppPage(title: l10n.myWallet, children: [
            InfoCard(icon: Icons.account_balance_wallet, title: l10n.balance, subtitle: l10n.amountEgp(state.balance.toStringAsFixed(1))),
            Text(l10n.transactions),
            const SizedBox(height: 10),
            if (state.items.isEmpty) InfoCard(title: l10n.emptyList),
            for (final item in state.items) InfoCard(title: item['title'] ?? '', subtitle: item['subtitle']),
            const SizedBox(height: 100),
          ]);
        },
      ),
    );
  }
}
