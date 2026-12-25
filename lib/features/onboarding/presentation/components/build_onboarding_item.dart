import 'package:isco_bus/core/network/local/session.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/localization/cubit/locale_cubit.dart';
import 'package:isco_bus/core/responsive/inject_responsive_info.dart';
import 'package:isco_bus/core/theme/app_colors.dart';
import 'package:isco_bus/features/login_or_register/presentation/ui_screen/login_or_register_screen.dart';
import 'package:isco_bus/features/onboarding/presentation/components/custom_TextButton.dart';
import 'package:isco_bus/features/onboarding/presentation/components/custom_button.dart';
import 'package:isco_bus/features/onboarding/presentation/domain/entities/onboarding_model.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

Widget buildOnboardingItem(
  BuildContext context,
  int index,
  PageController pageController,
  List<OnboardingModel> slides,
) {
  final item = slides[index];
  final textTheme = Theme.of(context).textTheme;
  final l10n = context.l10n;

  return SafeArea(
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 550),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 0.05.w),
          child: Column(
            children: [
              SizedBox(height: 0.015.h),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  index == 0
                      ? buildLanguageSwitcher(context, textTheme)
                      : CustomTextbutton(
                          onPressed: () {
                            pageController.previousPage(
                              duration: const Duration(milliseconds: 750),
                              curve: Curves.fastLinearToSlowEaseIn,
                            );
                          },
                          text: l10n.previous,
                        ),
                  CustomTextbutton(
                    onPressed: () {
                      Session.finishOnboarding();
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginOrRegisterScreen(),
                        ),
                      );
                    },
                    text: l10n.skip,
                  ),
                ],
              ),
              SizedBox(height: 0.02.h),
              Expanded(
                flex: 4,
                child: Center(
                  child: Image.asset(
                    item.image,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(height: 0.02.h),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      item.title,
                      textAlign: TextAlign.center,
                      style: textTheme.displaySmall?.copyWith(
                        fontSize: (0.072.w).clamp(24.0, 32.0),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.secondTitle,
                          style: textTheme.displaySmall?.copyWith(
                            fontSize: (0.072.w).clamp(24.0, 32.0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 0.015.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              item.highlightedText,
                              style: textTheme.displaySmall?.copyWith(
                                fontSize: (0.072.w).clamp(24.0, 32.0),
                                fontWeight: FontWeight.bold,
                                color: item.color,
                              ),
                            ),
                            SizedBox(height: 0.004.h),
                            Image.asset(
                              item.underlineImage,
                              width: item.underlineImageSize.w,
                              height: 0.018.h,
                              fit: BoxFit.contain,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 0.015.h),
              Flexible(
                flex: 2,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 0.03.w),
                  child: Text(
                    item.description,
                    style: textTheme.bodyMedium!.copyWith(
                      color: AppColors.secondaryGray,
                      fontSize: (0.038.w).clamp(13.0, 16.0),
                    ),
                    maxLines: 5,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(height: 0.02.h),
              SmoothPageIndicator(
                controller: pageController,
                count: slides.length,
                effect: ExpandingDotsEffect(
                  dotColor: Theme.of(context).colorScheme.surfaceContainer,
                  activeDotColor: index == slides.length - 1
                      ? Theme.of(context).colorScheme.onSurface
                      : item.color,
                  dotHeight: (0.012.h).clamp(8.0, 11.0),
                  expansionFactor: 4,
                  dotWidth: (0.012.h).clamp(8.0, 11.0),
                  spacing: 0.012.w,
                ),
              ),
              SizedBox(height: 0.025.h),
              SizedBox(
                width: 0.78.w,
                height: (0.062.h).clamp(44.0, 56.0),
                child: CustomButton(
                  onPressed: () {
                    if (index == slides.length - 1) {
                      Session.finishOnboarding();
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginOrRegisterScreen(),
                        ),
                      );
                    } else {
                      pageController.nextPage(
                        duration: const Duration(milliseconds: 750),
                        curve: Curves.fastLinearToSlowEaseIn,
                      );
                    }
                  },
                  color: slides[index].color,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      index == 0 ? l10n.getStarted : l10n.next,
                      style: textTheme.bodyMedium!.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 0.035.h),
            ],
          ),
        ),
      ),
    ),
  ); 
  
}
Widget buildLanguageSwitcher(BuildContext context, TextTheme textTheme) {
  final isArabic = Localizations.localeOf(context).languageCode == 'ar';

  return InkWell(
    borderRadius: BorderRadius.circular(20),
    onTap: () {
      final cubit = context.read<LocaleCubit>();
      if (isArabic) {
        cubit.setEnglish();
      } else {
        cubit.setArabic();
      }
    },
    child: Container(
      padding: EdgeInsets.symmetric(
        horizontal: (0.025.w).clamp(8.0, 12.0),
        vertical: (0.006.h).clamp(4.0, 8.0),
      ),
       decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.language,
            size: (0.049.w).clamp(16.0, 20.0),
            color: Theme.of(context).colorScheme.onSurface,
          ),
          SizedBox(width: (0.012.w).clamp(4.0, 8.0)),
          Text(
            isArabic ? 'AR': 'EN',
            style: textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: (0.032.w).clamp(11.5, 14.0),
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    ),
  );
}