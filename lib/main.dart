import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/core/localization/app_localizations.dart';
import 'package:isco_bus/core/localization/cubit/locale_cubit.dart';
import 'package:isco_bus/core/network/local/cashe_helper.dart';
import 'package:isco_bus/core/theme/app_theme.dart';
import 'package:isco_bus/core/theme/cubit/theme_cubit.dart';
import 'package:isco_bus/features/my_package/presentation/ui_screen/my_package_screen.dart';
import 'package:isco_bus/features/qr_view/presentation/ui/qr_view_screen.dart';
import 'package:isco_bus/features/request_line/presentation/ui_screen/request_line_screen.dart';
import 'package:isco_bus/features/splash_screen/presentation/ui_screen/splash_screen.dart';
import 'package:isco_bus/features/drive_map/presentation/ui_screen/drive_map_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  await CacheHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => LocaleCubit()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return BlocBuilder<LocaleCubit, Locale>(
            builder: (context, locale) {
              return MaterialApp(
                title: 'ISCO BUS',
                debugShowCheckedModeBanner: false,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeMode,
                locale: locale,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                localeResolutionCallback:
                    AppLocalizations.localeResolutionCallback,
                home: const  SplashScreen(),
              );
            },
          );
        },
      ),
    );
  }
}
