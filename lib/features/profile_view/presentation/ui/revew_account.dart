import 'package:isco_bus/core/localization/gender.dart';
import 'package:isco_bus/core/localization/cubit/locale_cubit.dart';
import 'package:isco_bus/features/profile_view/presentation/controller/cubit/profile_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/features/profile_view/presentation/component/profile_avatar.dart';
import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/theme/app_colors.dart';
import 'package:isco_bus/core/widgets/grediant_button.dart';
import 'package:isco_bus/features/profile_view/presentation/component/person_data_widget.dart';

class RevewAccount extends StatefulWidget {
  const RevewAccount({super.key});

  @override
  State<RevewAccount> createState() => _RevewAccountState();
}

class _RevewAccountState extends State<RevewAccount> {
  final TextEditingController namecontroller1 = TextEditingController();
  final TextEditingController datecontroller1 = TextEditingController();
  final TextEditingController gendercontroller1 = TextEditingController();
  final TextEditingController phonecontroller1 = TextEditingController();
  final TextEditingController emailcontroller1 = TextEditingController();
  final TextEditingController unicontroller1 = TextEditingController();
  final TextEditingController faccontroller1 = TextEditingController();
  final TextEditingController acadimcontroller1 = TextEditingController();
  final TextEditingController citycontroller1 = TextEditingController();
  final TextEditingController linecontroller1 = TextEditingController();
  final TextEditingController streetcontroller1 = TextEditingController();

  @override
  void initState() {
    super.initState();
    final data = context.read<ProfileCubit>().state.data;
    namecontroller1.text = data['name'] ?? '';
    datecontroller1.text = data['birthDate'] ?? '';
    gendercontroller1.text = genderLabel(AppLocalizations(context.read<LocaleCubit>().state), data['gender'] ?? '');
    phonecontroller1.text = data['phone'] ?? '';
    emailcontroller1.text = data['email'] ?? '';
    unicontroller1.text = data['university'] ?? '';
    faccontroller1.text = data['faculty'] ?? '';
    acadimcontroller1.text = data['year'] ?? '';
    citycontroller1.text = data['city'] ?? '';
    linecontroller1.text = data['line'] ?? '';
    streetcontroller1.text = data['street'] ?? '';
  }

  @override
  void dispose() {
    namecontroller1.dispose();
    datecontroller1.dispose();
    gendercontroller1.dispose();
    phonecontroller1.dispose();
    emailcontroller1.dispose();
    unicontroller1.dispose();
    faccontroller1.dispose();
    acadimcontroller1.dispose();
    citycontroller1.dispose();
    linecontroller1.dispose();
    streetcontroller1.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final avatarRadius = (0.095.w).clamp(32.0, 46.0);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: 0.04.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 0.015.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 0.03.w),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            Icons.arrow_back_ios,
                            size: (0.05.w).clamp(18.0, 24.0),
                          ),
                        ),
                        Expanded(
                          child: Center(
                            child: Text(
                              l10n.revewAccount,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodyLarge!.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: (0.042.w).clamp(15.0, 19.0),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: (0.11.w).clamp(40.0, 56.0)),
                      ],
                    ),
                  ),
                  SizedBox(height: 0.02.h),
                  ProfileAvatar(radius: avatarRadius),
                  SizedBox(height: 0.02.h),
                  PersonDataWidget(
                    text: l10n.fullName,
                    controller: namecontroller1,
                    hintText: "Gehad Wael",
                  ),
                  SizedBox(height: 0.012.h),
                  PersonDataWidget(
                    text: l10n.dateOfBirth,
                    controller: datecontroller1,
                    hintText: "15/01/2005",
                  ),
                  SizedBox(height: 0.012.h),
                  PersonDataWidget(
                    text: l10n.gender,
                    controller: gendercontroller1,
                    hintText: l10n.female,
                  ),
                  SizedBox(height: 0.012.h),
                  PersonDataWidget(
                    text: l10n.phone,
                    controller: phonecontroller1,
                    hintText: "+20 100 197 8380",
                  ),
                  SizedBox(height: 0.012.h),
                  PersonDataWidget(
                    text: l10n.email,
                    controller: emailcontroller1,
                    hintText: "bgamaal590@gmail.com",
                  ),
                  SizedBox(height: 0.012.h),
                  PersonDataWidget(
                    text: l10n.university,
                    controller: unicontroller1,
                    hintText: l10n.uniZagazig,
                  ),
                  SizedBox(height: 0.012.h),
                  PersonDataWidget(
                    text: l10n.faculty,
                    controller: faccontroller1,
                    hintText: l10n.facComputers,
                  ),
                  SizedBox(height: 0.012.h),
                  PersonDataWidget(
                    text: l10n.academicYear,
                    controller: acadimcontroller1,
                    hintText: l10n.yearSecond,
                  ),
                  SizedBox(height: 0.012.h),
                  PersonDataWidget(
                    text: l10n.city,
                    controller: citycontroller1,
                    hintText: "Mit Ghamr",
                  ),
                  SizedBox(height: 0.012.h),
                  PersonDataWidget(
                    text: l10n.line,
                    controller: linecontroller1,
                    hintText: l10n.lineN('1'),
                  ),
                  SizedBox(height: 0.012.h),
                  PersonDataWidget(
                    text: l10n.street,
                    controller: streetcontroller1,
                    hintText: "Daqdos street",
                  ),
                  SizedBox(height: 0.04.h),
                  GrediantButton(
                    width: 0.9.w,
                    height: (0.07.h).clamp(48.0, 60.0),
                    onTap: () async {
                      final email = emailcontroller1.text.trim();
                      if (email.isNotEmpty && !RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$').hasMatch(email)) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.enterValidEmail)));
                        return;
                      }
                      await context.read<ProfileCubit>().update({'name': namecontroller1.text.trim(), 'birthDate': datecontroller1.text.trim(), 'gender': genderKey(gendercontroller1.text.trim()), 'phone': phonecontroller1.text.trim(), 'email': emailcontroller1.text.trim(), 'university': unicontroller1.text.trim(), 'faculty': faccontroller1.text.trim(), 'year': acadimcontroller1.text.trim(), 'city': citycontroller1.text.trim(), 'line': linecontroller1.text.trim(), 'street': streetcontroller1.text.trim()});
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.savedProfile)));
                    },
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    borderRadius: 30,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        l10n.save,
                        style: textTheme.titleMedium!.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 0.02.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}