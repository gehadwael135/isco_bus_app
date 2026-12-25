import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/widgets/app_page.dart';
import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/features/faq/presentation/controller/cubit/faq_cubit.dart';
import 'package:isco_bus/features/call_us/presentation/ui_screen/call_us_screen.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (_) => FaqCubit(),
      child: BlocBuilder<FaqCubit, FaqState>(
        builder: (context, state) {
          final cubit = context.read<FaqCubit>();
          final faqs = [
            (l10n.faqQ1, l10n.faqA1),
            (l10n.faqQ2, l10n.faqA2),
            (l10n.faqQ3, l10n.faqA3),
          ];
          return AppPage(
            title: l10n.faqs,
            children: [
              for (var i = 0; i < faqs.length; i++)
                InfoCard(
                  title: faqs[i].$1,
                  subtitle: state.opened == i ? faqs[i].$2 : null,
                  onTap: () => cubit.toggle(i),
                ),
              PrimaryButton(
                label: l10n.callUs,
                onTap: () => push(context, const CallUsScreen()),
              ),
            ],
          );
        },
      ),
    );
  }
}
