import 'dart:ui';

import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/theme/app_colors.dart';

class OnboardingModel {
  final String image;
  final String title;
  final String secondTitle;
  final String highlightedText;
  final String description;
  final String underlineImage;
  final Color color;
  final double underlineImageSize;

  const OnboardingModel({
    required this.image,
    required this.title,
    required this.highlightedText,
    required this.description,
    required this.underlineImage,
    required this.color,
    required this.underlineImageSize,
    required this.secondTitle,
  });
}

List<OnboardingModel> onboardingData(AppLocalizations l10n) => [
      OnboardingModel(
        image: "assets/images/تصميم-الأحمر 1.png",
        title: l10n.onboarding1Title,
        secondTitle: l10n.onboarding1SecondTitle,
        highlightedText: l10n.onboarding1Highlight,
        description: l10n.onboarding1Description,
        underlineImage: "assets/images/Vector 2524.png",
        color: AppColors.primaryRed,
        underlineImageSize: 0.19,
      ),
      OnboardingModel(
        image: "assets/images/تصميم-دهبي 1.png",
        title: l10n.onboarding2Title,
        secondTitle: l10n.onboarding2SecondTitle,
        highlightedText: l10n.onboarding2Highlight,
        description: l10n.onboarding2Description,
        underlineImage: "assets/images/Vector 2524 (1).png",
        color: AppColors.secondary,
        underlineImageSize: 0.4,
      ),
      OnboardingModel(
        image: "assets/images/رمادي 1.png",
        title: l10n.onboarding3Title,
        secondTitle: l10n.onboarding3SecondTitle,
        highlightedText: l10n.onboarding3Highlight,
        description: l10n.onboarding3Description,
        underlineImage: "assets/images/Vector 2524 (2).png",
        color: AppColors.secondaryGray,
        underlineImageSize: 0.4,
      ),
    ];
