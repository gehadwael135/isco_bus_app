import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/widgets/app_page.dart';
import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/features/cashback/presentation/controller/cubit/cashback_cubit.dart';
import 'package:isco_bus/features/wallet_view/presentation/ui/wallet_view_screen.dart';

class CashbackScreen extends StatelessWidget {
  const CashbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (_) => CashbackCubit()..load(),
      child: BlocBuilder<CashbackCubit, CashbackState>(
        builder: (context, state) {
          final cubit = context.read<CashbackCubit>();
          return AppPage(title: l10n.cashback, children: [
            InfoCard(icon: Icons.percent, title: l10n.totalCashback, subtitle: l10n.amountEgp(state.total.toStringAsFixed(1))),
            Text(l10n.cashbackHint),
            PrimaryButton(label: l10n.myWallet, onTap: () => push(context, const WalletViewScreen())),
          ]);
        },
      ),
    );
  }
}
