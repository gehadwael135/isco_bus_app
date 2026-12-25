import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/widgets/app_page.dart';
import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/features/subscribe_now/presentation/controller/cubit/checkout_cubit.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key, required this.term, required this.seat});
  final int term;
  final String seat;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (_) => CheckoutCubit(),
      child: BlocBuilder<CheckoutCubit, CheckoutState>(
        builder: (context, state) {
          final cubit = context.read<CheckoutCubit>();
          if (state.paid) {
            return SuccessView(title: l10n.paymentDone, subtitle: l10n.paymentDoneSub, button: l10n.goHome, onTap: () => goHome(context));
          }
          final methods = [l10n.payWallet, l10n.payCard, l10n.payCash];
          final terms = [l10n.firstTerm, l10n.secondTerm, l10n.summer];
          return AppPage(title: l10n.checkoutTitle, children: [
            InfoCard(title: term >= 0 ? terms[term] : l10n.myPackages, subtitle: '${l10n.seatLabel}: $seat'),
            for (var i = 0; i < methods.length; i++)
              InfoCard(
                icon: state.method == i ? Icons.radio_button_checked : Icons.radio_button_off,
                title: methods[i],
                onTap: () => cubit.selectMethod(i),
              ),
            PrimaryButton(
              label: l10n.payNow,
              onTap: () {
                if (!state.loading) cubit.pay(term: term, seat: seat);
              },
            ),
          ]);
        },
      ),
    );
  }
}
