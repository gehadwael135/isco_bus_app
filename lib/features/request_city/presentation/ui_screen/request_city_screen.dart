import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/widgets/app_page.dart';
import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/features/request_city/presentation/controller/cubit/request_city_cubit.dart';

class RequestCityScreen extends StatefulWidget {
  const RequestCityScreen({super.key});
  @override
  State<RequestCityScreen> createState() => _RequestCityScreenState();
}

class _RequestCityScreenState extends State<RequestCityScreen> {
  final _formKey = GlobalKey<FormState>();
  final _city = TextEditingController();
  final _university = TextEditingController();
  final _pickup = TextEditingController();

  @override
  void dispose() {
    _city.dispose();
    _university.dispose();
    _pickup.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (_) => RequestCityCubit(),
      child: BlocBuilder<RequestCityCubit, RequestCityState>(
        builder: (context, state) {
          final cubit = context.read<RequestCityCubit>();

          if (state.sent) {
            return SuccessView(title: l10n.requestSent, subtitle: l10n.requestSentSub, button: l10n.goHome, onTap: () => goHome(context));
          }
          return AppPage(title: l10n.requestCity, children: [
            Form(
              key: _formKey,
              child: Column(children: [
                for (final field in [(_city, l10n.cityField), (_university, l10n.universityField), (_pickup, l10n.pickupPoint)])
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: TextFormField(
                      controller: field.$1,
                      decoration: InputDecoration(hintText: field.$2),
                      validator: (v) => (v ?? '').trim().isEmpty ? l10n.requiredField : null,
                    ),
                  ),
              ]),
            ),
            PrimaryButton(
              label: l10n.sendRequest,
              onTap: () {
                if (state.loading || !_formKey.currentState!.validate()) return;
                cubit.send(city: _city.text, university: _university.text, pickup: _pickup.text);
              },
            ),
          ]);
        },
      ),
    );
  }
}
