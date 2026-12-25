import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/features/social_auth/presentation/controller/cubit/social_auth_cubit.dart';

Future<void> socialSignIn(BuildContext context, String provider) async {
  final messenger = ScaffoldMessenger.of(context);
  final l10n = context.l10n;
  final cubit = SocialAuthCubit();
  await cubit.signIn(provider);
  final state = cubit.state;
  if (state is SocialAuthUnavailable) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.socialUnavailable(state.provider))));
  }
  await cubit.close();
}
