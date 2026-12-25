import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/widgets/app_page.dart';
import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/features/reset_password/presentation/controller/cubit/reset_password_cubit.dart';
import 'package:isco_bus/features/login_screen/presentation/ui_screen/login_screen.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});
  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (_) => ResetPasswordCubit(),
      child: BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
        builder: (context, state) {
          final cubit = context.read<ResetPasswordCubit>();

          return AppPage(title: l10n.resetNewTitle, children: [
            Form(
              key: _formKey,
              child: Column(children: [
                TextFormField(
                  controller: _password,
                  obscureText: true,
                  decoration: InputDecoration(hintText: l10n.newPassword),
                  validator: (v) => (v ?? '').length < 8 ? l10n.passwordRule : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _confirm,
                  obscureText: true,
                  decoration: InputDecoration(hintText: l10n.confirmPassword),
                  validator: (v) => v != _password.text ? l10n.passwordMismatch : null,
                ),
              ]),
            ),
            PrimaryButton(
              label: l10n.save,
              onTap: () async {
                if (state.loading || !_formKey.currentState!.validate()) return;
                await cubit.submit(_password.text);
                if (!context.mounted) return;
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => route.isFirst,
                );
              },
            ),
          ]);
        },
      ),
    );
  }
}
