import 'package:isco_bus/features/profile_view/presentation/controller/cubit/profile_cubit.dart';
import 'package:isco_bus/core/network/local/session.dart';
import 'package:isco_bus/features/register_success/presentation/ui_screen/account_created_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/features/otp_verification/presenation/controller/cubit/otp_cubit.dart';
import 'package:isco_bus/core/widgets/go_home.dart';
import 'package:isco_bus/features/reset_password/presentation/ui_screen/reset_password_screen.dart';
import 'package:flutter/material.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/theme/app_colors.dart';
import 'package:isco_bus/core/widgets/custom_text_field.dart';
import 'package:isco_bus/core/widgets/grediant_button.dart';
import 'package:isco_bus/core/widgets/static_widget.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key, this.isNewAccount = false});
  final bool isNewAccount;

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final TextEditingController otpController1 = TextEditingController();
  final TextEditingController otpController2 = TextEditingController();
  final TextEditingController otpController3 = TextEditingController();
  final TextEditingController otpController4 = TextEditingController();

  @override
  void dispose() {
    otpController1.dispose();
    otpController2.dispose();
    otpController3.dispose();
    otpController4.dispose();
    super.dispose();
  }

  Widget _buildOtpBox(TextEditingController controller) {
    return CustomTextField(
      horizontal: 0.01.w,
      height: (0.07.h).clamp(46.0, 62.0),
      width: (0.17.w).clamp(52.0, 84.0),
      hintText: "-",
      maxLength: 1,
      controller: controller,
      keyboardType: TextInputType.number,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 550),
            child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: 0.03.h),
              child: Column(
                children: [
                  SizedBox(height: 0.02.h),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Padding(
                      padding: EdgeInsetsDirectional.only(start: 0.03.w),
                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.arrow_back_ios),
                      ),
                    ),
                  ),
                  SizedBox(height: 0.06.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 0.06.w),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        l10n.otpVerification,
                        textAlign: TextAlign.center,
                        style: textTheme.displayLarge!.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: (0.06.w).clamp(20.0, 26.0),
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 0.02.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 0.06.w),
                    child: Text(
                      l10n.otpCheckEmail(context.read<ProfileCubit>().state.email),
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium!.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppColors.thirdGray,
                        fontSize: (0.036.w).clamp(12.5, 15.5),
                      ),
                    ),
                  ),
                  SizedBox(height: 0.052.h),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 0.05.w),
                        child: Text(
                          l10n.otpCode,
                          textAlign: TextAlign.center,
                          style: textTheme.bodyLarge!.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                      ),
                      SizedBox(height: 0.012.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 0.04.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildOtpBox(otpController1),
                            _buildOtpBox(otpController2),
                            _buildOtpBox(otpController3),
                            _buildOtpBox(otpController4),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 0.04.h),
                  GrediantButton(
                    width: 0.9.w,
                    height: (0.07.h).clamp(48.0, 60.0),
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    borderRadius: 16,
                    onTap: () async {
                      final code = otpController1.text + otpController2.text + otpController3.text + otpController4.text;
                      if (code.length != 4) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.enterFullCode)));
                        return;
                      }
                      if (!widget.isNewAccount) {
                        push(context, const ResetPasswordScreen());
                        return;
                      }
                      final accountType = context.read<ProfileCubit>().state.data['accountType'];
                      await Session.login(role: accountType == 'Supervisor' ? 'supervisor' : 'user');
                      if (!context.mounted) return;
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const AccountCreatedScreen()),
                        (route) => false,
                      );
                    },
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        l10n.verify,
                        style: textTheme.titleMedium!.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 0.01.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 0.05.w),
                    child: BlocProvider(
                          create: (_) => OtpCubit()..startTimer(),
                          child: BlocBuilder<OtpCubit, OtpState>(
                            builder: (context, state) => Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [Flexible(
                          child: TextButton(
                            onPressed: context.read<OtpCubit>().resend,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                l10n.resend,
                                textAlign: TextAlign.center,
                                style: textTheme.bodyMedium!.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.thirdGray,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Text(
                          '${(state.seconds ~/ 60).toString().padLeft(2, '0')}:${(state.seconds % 60).toString().padLeft(2, '0')}',
                          textAlign: TextAlign.center,
                          style: textTheme.bodyMedium!.copyWith(
                            fontWeight: FontWeight.w400,
                            color: AppColors.thirdGray,
                          ),
                        ),
                              ],
                            ),
                          ),
                        ),
                  ),
                  SizedBox(height: 0.12.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 0.08.w),
                    child: staticText(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
