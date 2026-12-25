
import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_sizes.dart';
import 'app_text_styles.dart';


class AppTheme {
  AppTheme._();

  
 
  
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,

 
   
    colorScheme: ColorScheme.light(
      primary: AppColors.brightRed,
      onPrimary: AppColors.white,

      secondary: AppColors.secondary,
      onSecondary: AppColors.white,
      secondaryContainer: AppColors.darkGray,
      error: AppColors.error,
      onPrimaryContainer: AppColors.thirdGray.withOpacity(0.2),

      surface: AppColors.white,
      onSurface: AppColors.darkBlack,
      onSurfaceVariant: AppColors.darkGray,

      surfaceContainerLow: const Color(0xFFFAFAFA),
      surfaceContainer: AppColors.gray,
      surfaceContainerHighest: AppColors.lightGray,

      outline: AppColors.secondaryGray,
    ),

    
    scaffoldBackgroundColor: AppColors.white,

    
    
    appBarTheme: AppBarTheme(
      
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      scrolledUnderElevation: 0,
      foregroundColor: AppColors.darkBlack,
      elevation: 0,
      centerTitle: true,
      toolbarHeight: AppSizes.appBarHeight,

      titleTextStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.white,
      ),

      iconTheme: const IconThemeData(
        color: AppColors.darkBlack,
        size: AppSizes.iconM,
      ),
    ),

    
    
    textTheme: const TextTheme(
      displayLarge: AppTextStyles.displayLarge,
      displayMedium: AppTextStyles.displayMedium,

      headlineLarge: AppTextStyles.headlineLarge,
      headlineMedium: AppTextStyles.headlineMedium,
      headlineSmall: AppTextStyles.headlineSmall,

      titleLarge: AppTextStyles.titleLarge,
      titleMedium: AppTextStyles.titleMedium,
      titleSmall: AppTextStyles.titleSmall,

      bodyLarge: AppTextStyles.bodyLarge,
      bodyMedium: AppTextStyles.bodyMedium,
      bodySmall: AppTextStyles.bodySmall,

      labelLarge: AppTextStyles.labelLarge,
      labelMedium: AppTextStyles.labelMedium,
      labelSmall: AppTextStyles.labelSmall,
    ),

    
   
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryRed,
        foregroundColor: AppColors.white,

        minimumSize: const Size(
          double.infinity,
          AppSizes.buttonHeight,
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AppSizes.radiusM,
          ),
        ),

        elevation: 0,

        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    
    
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.transparent,

        textStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.black
        ),
      ),
    ),

   
   
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.white,

      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingM,
        vertical: AppSizes.paddingM,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          AppSizes.radiusM,
        ),
        borderSide: const BorderSide(
          color: AppColors.secondaryGray,
        ),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          AppSizes.radiusM,
        ),
        borderSide: const BorderSide(
          color: AppColors.secondaryGray,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          AppSizes.radiusM,
        ),
        borderSide: const BorderSide(
          color: AppColors.primaryRed,
          width: 2,
        ),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          AppSizes.radiusM,
        ),
        borderSide: const BorderSide(
          color: AppColors.error,
        ),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          AppSizes.radiusM,
        ),
        borderSide: const BorderSide(
          color: AppColors.error,
          width: 2,
        ),
      ),

      labelStyle: const TextStyle(
        color: AppColors.secondaryGray,
      ),

      hintStyle: const TextStyle(
        color: AppColors.secondaryGray,
      ),

      prefixIconColor: AppColors.secondaryGray,
      suffixIconColor: AppColors.secondaryGray,
    ),

   
    
    cardTheme: CardThemeData(
      color: AppColors.white,
      elevation: 3,
      margin: EdgeInsets.zero,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppSizes.radiusS,
        ),
      ),
    ),

    
    
    dividerTheme: const DividerThemeData(
      color: AppColors.secondaryGray,
      thickness: 1,
      space: 1,
    ),

   
    
    iconTheme: const IconThemeData(
      color: AppColors.black,
      size: AppSizes.iconM,
    ),

    
    
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.white,

      indicatorColor: AppColors.secondary,

      elevation: 3,

      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.black,
        ),
      ),
    ),

    
   
    bottomNavigationBarTheme:
        const BottomNavigationBarThemeData(
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.primaryRed,
      unselectedItemColor: AppColors.secondaryGray,
      elevation: 8,
      type: BottomNavigationBarType.fixed,
    ),

    
    
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.white,
      elevation: 8,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppSizes.radiusL,
        ),
      ),

      titleTextStyle: AppTextStyles.titleLarge,
      contentTextStyle: AppTextStyles.bodyMedium,
    ),

    
    
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.white,
      elevation: 8,
      showDragHandle: true,
    ),

   
    
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.darkBlack,

      contentTextStyle: const TextStyle(
        color: AppColors.white,
        fontSize: 14,
      ),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppSizes.radiusM,
        ),
      ),

      behavior: SnackBarBehavior.floating,
    ),

   
    
    drawerTheme: const DrawerThemeData(
      backgroundColor: AppColors.white,
    ),
  );

  
  
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,

    
    colorScheme: ColorScheme.dark(
      primary: AppColors.primaryRed,
      onPrimary: AppColors.white,

      secondary: AppColors.secondary,
      onSecondary: AppColors.white,
      secondaryContainer: AppColors.darkGray,
      onPrimaryContainer: AppColors.thirdGray.withOpacity(0.2),

      error: AppColors.error,
      onError: AppColors.white,

      surface: AppColors.darkBlack,
      onSurface: AppColors.white,
      onSurfaceVariant: AppColors.secondaryGray,

      surfaceContainerLow: AppColors.dark,
      surfaceContainer: const Color(0xFF2A2A2A),
      surfaceContainerHighest: const Color(0xFF242424),

      outline: AppColors.secondaryGray,
    ),

   
  
    scaffoldBackgroundColor: AppColors.dark,

   
    
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      scrolledUnderElevation: 0,
      foregroundColor: AppColors.white,
      elevation: 0,
      centerTitle: true,

      toolbarHeight: AppSizes.appBarHeight,

      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.white,
      ),

      iconTheme: IconThemeData(
        color: AppColors.white,
        size: AppSizes.iconM,
      ),
    ),

   
    
    textTheme: TextTheme(
      displayLarge: AppTextStyles.displayLarge.copyWith(
        color: AppColors.white,
      ),

      displayMedium: AppTextStyles.displayMedium.copyWith(
        color: AppColors.white,
      ),

      headlineLarge: AppTextStyles.headlineLarge.copyWith(
        color: AppColors.white,
      ),

      headlineMedium: AppTextStyles.headlineMedium.copyWith(
        color: AppColors.white,
      ),

      headlineSmall: AppTextStyles.headlineSmall.copyWith(
        color: AppColors.white,
      ),

      titleLarge: AppTextStyles.titleLarge.copyWith(
        color: AppColors.white,
      ),

      titleMedium: AppTextStyles.titleMedium.copyWith(
        color: AppColors.white,
      ),

      titleSmall: AppTextStyles.titleSmall.copyWith(
        color: AppColors.white,
      ),

      bodyLarge: AppTextStyles.bodyLarge.copyWith(
        color: AppColors.white,
      ),

      bodyMedium: AppTextStyles.bodyMedium.copyWith(
        color: AppColors.secondaryGray,
      ),

      bodySmall: AppTextStyles.bodySmall.copyWith(
        color: AppColors.secondaryGray,
      ),

      labelLarge: AppTextStyles.labelLarge.copyWith(
        color: AppColors.white,
      ),
      labelMedium: AppTextStyles.labelMedium.copyWith(
        color: AppColors.white,
      ),
      labelSmall: AppTextStyles.labelSmall.copyWith(
        color: AppColors.secondaryGray,
      ),
    ),

    
   
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryRed,
        foregroundColor: AppColors.white,

        minimumSize: const Size(
          double.infinity,
          AppSizes.buttonHeight,
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AppSizes.radiusM,
          ),
        ),

        elevation: 0,

        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

   
    
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.transparent,

        textStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.white,
        ),
      ),
    ),

   
   
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkBlack,

      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingM,
        vertical: AppSizes.paddingM,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          AppSizes.radiusM,
        ),
        borderSide: const BorderSide(
          color: AppColors.secondaryGray,
        ),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          AppSizes.radiusM,
        ),
        borderSide: const BorderSide(
          color: AppColors.secondaryGray,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          AppSizes.radiusM,
        ),
        borderSide: const BorderSide(
          color: AppColors.primaryRed,
          width: 2,
        ),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          AppSizes.radiusM,
        ),
        borderSide: const BorderSide(
          color: AppColors.error,
        ),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          AppSizes.radiusM,
        ),
        borderSide: const BorderSide(
          color: AppColors.error,
          width: 2,
        ),
      ),

      hintStyle: const TextStyle(
        color: AppColors.secondaryGray,
      ),

      labelStyle: const TextStyle(
        color: AppColors.secondaryGray,
      ),

      prefixIconColor: AppColors.secondaryGray,
      suffixIconColor: AppColors.secondaryGray,
    ),

    
    
    cardTheme: CardThemeData(
      color: AppColors.darkBlack,
      elevation: 2,
      margin: EdgeInsets.zero,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppSizes.radiusS,
        ),
      ),
    ),

    
    
    dividerTheme: const DividerThemeData(
      color: AppColors.secondaryGray,
      thickness: 1,
      space: 1,
    ),

   
    
    iconTheme: const IconThemeData(
      color: AppColors.white,
      size: AppSizes.iconM,
    ),

    
   
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.darkBlack,
      indicatorColor: AppColors.primary,
      elevation: 3,
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.white,
        ),
      ),
    ),

   
    bottomNavigationBarTheme:
        const BottomNavigationBarThemeData(
      backgroundColor: AppColors.darkBlack,
      selectedItemColor: AppColors.primaryRed,
      unselectedItemColor: AppColors.secondaryGray,
      elevation: 8,
      type: BottomNavigationBarType.fixed,
    ),

    
    
    tabBarTheme: const TabBarThemeData(
      labelColor: AppColors.primaryRed,
      unselectedLabelColor: AppColors.secondaryGray,
      indicatorColor: AppColors.primaryRed,
    ),

    
    
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.darkBlack,
      elevation: 8,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppSizes.radiusL,
        ),
      ),

      titleTextStyle: AppTextStyles.titleLarge.copyWith(
        color: AppColors.white,
      ),
      contentTextStyle: AppTextStyles.bodyMedium.copyWith(
        color: AppColors.secondaryGray,
      ),
    ),

    
    
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.darkBlack,
      elevation: 8,
      showDragHandle: true,
    ),

    
    
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.black,

      contentTextStyle: const TextStyle(
        color: AppColors.white,
        fontSize: 14,
      ),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppSizes.radiusM,
        ),
      ),

      behavior: SnackBarBehavior.floating,
    ),


   
    
    drawerTheme: const DrawerThemeData(
      backgroundColor: AppColors.darkBlack,
    ),
  );
}
