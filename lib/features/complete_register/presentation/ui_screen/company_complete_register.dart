import 'package:isco_bus/features/profile_view/presentation/controller/cubit/profile_cubit.dart';
import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:isco_bus/features/otp_verification/presenation/ui_screen/otp_verification_screen.dart';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/theme/app_colors.dart';
import 'package:isco_bus/features/complete_register/presentation/component/column_widget.dart';
import 'package:isco_bus/features/complete_register/presentation/component/company_text_field.dart';
import 'package:isco_bus/features/complete_register/presentation/controller/cubit/complete_register_cubit.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class CompanyCompleteRegister extends StatefulWidget {
  const CompanyCompleteRegister({super.key});

  @override
  State<CompanyCompleteRegister> createState() =>
      _CompanyCompleteRegisterState();
}

class _CompanyCompleteRegisterState extends State<CompanyCompleteRegister> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController headquartersController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    nameController.dispose();
    headquartersController.dispose();
    cityController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CompleteRegisterCubit(),
      child: Scaffold(
        body: BlocConsumer<CompleteRegisterCubit, CompleteRegisterState>(
          listener: (context, state) {},
          builder: (context, state) {
            var cubit = context.read<CompleteRegisterCubit>();
            final l10n = context.l10n;
            return Form(
              key: _formKey,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          height: 0.48.h,
                          child: Image.asset(
                            "assets/images/wave_lines_2.png",
                            fit: BoxFit.cover,
                          ),
                        ),
                        SafeArea(
                          bottom: false,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: Padding(
                                  padding: EdgeInsetsDirectional.only(
                                    start: 0.03.w,
                                    top: 0.01.h,
                                  ),
                                  child: IconButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    icon: const Icon(Icons.arrow_back_ios),
                                  ),
                                ),
                              ),
                              SizedBox(height: 0.015.h),
                              Padding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 0.05.w),
                                child: GradientText(
                                  l10n.completeRegistration,
                                  textAlign: TextAlign.center,
                                  style:
                                      Theme.of(context).textTheme.headlineLarge,
                                  gradientType: GradientType.linear,
                                  gradientDirection: GradientDirection.ltr,
                                  radius: 0.4,
                                  colors: [
                                    AppColors.brightRed,
                                    AppColors.primary,
                                  ],
                                ),
                              ),
                              SizedBox(height: 0.01.h),
                              Padding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 0.08.w),
                                child: Text(
                                  l10n.completeRegistrationHint,
                                  textAlign: TextAlign.center,
                                  style:
                                      Theme.of(context).textTheme.labelMedium,
                                ),
                              ),
                              SizedBox(height: 0.03.h),
                              CompanyTextField(
                                text: l10n.companyName,
                                controller: nameController,
                                hintText: l10n.enterCompanyName,
                              ),
                              SizedBox(height: 0.015.h),
                              CompanyTextField(
                                text: l10n.companyHeadquarters,
                                controller: headquartersController,
                                hintText: l10n.enterCompanyHeadquarters,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 0.015.h),
                    CompanyTextField(
                      text: l10n.city,
                      controller: cityController,
                      hintText: l10n.enterCity,
                    ),
                    SizedBox(height: 0.015.h),
                    CompanyTextField(
                      text: l10n.addressInDetail,
                      controller: addressController,
                      hintText: l10n.enterAddressInDetail,
                    ),
                    SizedBox(height: 0.025.h),
                    ColumnWidget(
                      image: cubit.cardImageCompany != null
                          ? File(cubit.cardImageCompany!.path)
                          : null,
                      uploadOnTap: () {
                        cubit.pickImagCardCampany();
                      },
                      registerOnTap: () async {
                        if (!_formKey.currentState!.validate()) return;
                        final error = cubit.cardImageCompany == null ? l10n.cardImageRequired : null;
                        if (error != null) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
                          return;
                        }
                        await context.read<ProfileCubit>().update({
                          'companyName': nameController.text.trim(),
                          'city': cityController.text.trim(),
                          'headquarters': headquartersController.text.trim(),
                          'street': addressController.text.trim(),
                        });
                        if (!context.mounted) return;
                        push(context, const OtpVerificationScreen(isNewAccount: true));
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}