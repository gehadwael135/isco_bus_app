import 'package:isco_bus/core/network/local/session.dart';
import 'package:isco_bus/features/profile_view/presentation/controller/cubit/profile_cubit.dart';
import 'package:isco_bus/features/social_auth/presentation/component/social_sign_in.dart';
import 'package:isco_bus/features/supervisor/presentation/ui_screen/supervisor_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/theme/app_colors.dart';
import 'package:isco_bus/core/widgets/custom_text_field.dart';
import 'package:isco_bus/core/widgets/grediant_button.dart';
import 'package:isco_bus/core/widgets/small_container.dart';
import 'package:isco_bus/features/bottom_navigation/presentation/ui_screen/bottom_navigation_view.dart';
import 'package:isco_bus/features/choose_type_account_for_register/presentation/ui_screen/choose_type_account.dart';
import 'package:isco_bus/features/forget_password/presentation/ui_screen/forget_password_screen.dart';
import 'package:isco_bus/features/login_screen/presentation/controller/cubit/login_cubit.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocProvider(
      create: (context) => LoginCubit(),
      child: Scaffold(
        body: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {},
          builder: (context, state) {
            var cubit = context.read<LoginCubit>();
            final l10n = context.l10n;
            return Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: EdgeInsets.only(bottom: 0.04.h),
                child: Stack(
                  children: [
                  
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: SizedBox(
                        width: double.infinity,
                        height: 0.5.h,
                        child: Image.asset(
                          "assets/images/wave_lines.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    SafeArea(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 550),
                          child: Column(
                            children: [
                              
                              Padding(
                                padding: EdgeInsetsDirectional.only(
                                  top: 0.015.h,
                                  start: 0.03.w,
                                ),
                                child: Align(
                                  alignment: AlignmentDirectional.centerStart,
                                  child: IconButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    icon: const Icon(Icons.arrow_back_ios),
                                  ),
                                ),
                              ),

                              SizedBox(height: 0.03.h),

                              Padding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 0.06.w),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: GradientText(
                                    l10n.loginHere,
                                    textAlign: TextAlign.center,
                                    style: textTheme.displayLarge,
                                    gradientType: GradientType.linear,
                                    gradientDirection: GradientDirection.ltr,
                                    radius: 0.4,
                                    colors: [
                                      AppColors.brightRed,
                                      AppColors.primary,
                                    ],
                                  ),
                                ),
                              ),

                              SizedBox(height: 0.02.h),

                              Padding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 0.06.w),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    l10n.welcomeBack,
                                    textAlign: TextAlign.center,
                                    style: textTheme.displayLarge!.copyWith(
                                      fontWeight: FontWeight.w600,
                                      fontSize: (0.06.w).clamp(20.0, 26.0),
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(height: 0.045.h),

                              CustomTextField(
                                hintText:
                                    l10n.enterEmailUsernamePhone,
                                controller: emailController,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return l10n.pleaseEnterEmailUsernamePhone;
                                  }

                                  final input = value.trim();

                                  final emailRegex = RegExp(
                                    r'^[\w\.-]+@[\w\.-]+\.\w+$',
                                  );

                                  final phoneRegex = RegExp(
                                    r'^\+?\d{10,15}$',
                                  );

                                  final usernameRegex = RegExp(
                                    r'^[a-zA-Z0-9_]{3,30}$',
                                  );

                                  if (emailRegex.hasMatch(input) ||
                                      phoneRegex.hasMatch(input) ||
                                      usernameRegex.hasMatch(input)) {
                                    return null;
                                  }

                                  return l10n.enterValidEmailUsernamePhone;
                                },
                              ),

                              SizedBox(height: 0.022.h),

                              CustomTextField(
                                hintText: l10n.enterYourPassword,
                                keyboardType: TextInputType.visiblePassword,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return l10n.passwordRequired;
                                  }

                                  if (value.length < 8) {
                                    return l10n.passwordMustBe8;
                                  }

                                  return null;
                                },
                                passwordIcon: IconButton(
                                  onPressed: () {
                                    cubit.changeScure();
                                  },
                                  icon: cubit.isScure
                                      ? const Icon(Icons.visibility_outlined)
                                      : const Icon(
                                          Icons.visibility_off_outlined,
                                        ),
                                ),
                                controller: passwordController,
                                obscureText: !cubit.isScure,
                              ),

                              Padding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 0.04.w),
                                child: Align(
                                  alignment: AlignmentDirectional.centerEnd,
                                  child: TextButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const ForgetPasswordScreen(),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      l10n.forgotPassword,
                                      style: textTheme.bodyLarge!.copyWith(
                                        color: AppColors.primaryLightRed,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              CheckboxListTile(
                                value: cubit.isSupervisor,
                                onChanged: (value) => cubit.changeRole(value ?? false),
                                title: Text(l10n.loginAsSupervisor, style: textTheme.bodyLarge),
                                activeColor: AppColors.primary,
                                controlAffinity: ListTileControlAffinity.leading,
                                contentPadding: EdgeInsets.symmetric(horizontal: 0.05.w),
                              ),

                              SizedBox(height: 0.015.h),

                              Padding(
                                padding:  EdgeInsets.symmetric(horizontal: 0.03.w),
                                child: GrediantButton(
                                  width: 0.9.w,
                                  height: (0.068.h).clamp(48.0, 60.0),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.darkBlack,
                                      blurRadius: 15,
                                      spreadRadius: 1,
                                      offset: const Offset(0, 7),
                                    ),
                                  ],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  onTap: () async {
                                    if (_formKey.currentState!.validate()) {
                                      final input = emailController.text.trim();
                                      final supervisor = cubit.isSupervisor;
                                      await Session.login(role: supervisor ? 'supervisor' : 'user');
                                      if (!context.mounted) return;
                                      final key = input.contains('@')
                                          ? 'email'
                                          : RegExp(r'^\+?\d+$').hasMatch(input)
                                              ? 'phone'
                                              : 'name';
                                      await context.read<ProfileCubit>().update({key: input});
                                      if (!context.mounted) return;
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => supervisor
                                              ? const SupervisorHomeScreen()
                                              : const BottomNavigationView(),
                                        ),
                                        (route) => false,
                                      );
                                    }
                                  },
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      l10n.signIn,
                                      style: textTheme.titleLarge!.copyWith(
                                        color: AppColors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(height: 0.03.h),

                              TextButton(
                                onPressed: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const ChooseTypeAccount(),
                                    ),
                                  );
                                },
                                child: Text(
                                  l10n.createNewAccount,
                                  style: textTheme.bodyLarge!.copyWith(
                                    color: AppColors.secondaryGray,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),

                              SizedBox(height: 0.025.h),

                              Text(
                                l10n.orContinueWith,
                                style: textTheme.titleMedium!.copyWith(
                                  color: AppColors.primaryLightRed,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),

                              SizedBox(height: 0.03.h),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SmallContainer(
                                    onTap: () => socialSignIn(context, 'Google'),
                                    width: (0.18.w).clamp(56.0, 80.0),
                                    height: (0.06.h).clamp(44.0, 56.0),
                                    child: const Icon(
                                      Icons.g_mobiledata_rounded,
                                      size: 35,
                                    ),
                                  ),
                                  SizedBox(width: 0.035.w),
                                  SmallContainer(
                                    onTap: () => socialSignIn(context, 'Facebook'),
                                    width: (0.18.w).clamp(56.0, 80.0),
                                    height: (0.06.h).clamp(44.0, 56.0),
                                    child: const Icon(
                                      Icons.facebook,
                                      size: 25,
                                    ),
                                  ),
                                  SizedBox(width: 0.035.w),
                                  SmallContainer(
                                    onTap: () => socialSignIn(context, 'Apple'),
                                    width: (0.18.w).clamp(56.0, 80.0),
                                    height: (0.06.h).clamp(44.0, 56.0),
                                    child: const Icon(
                                      Icons.apple,
                                      size: 25,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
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
