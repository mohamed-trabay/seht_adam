import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:unique_supplement/core/localization/app_localizations.dart';
import 'package:unique_supplement/core/localization/language_cubit/language_cubit.dart';
import 'package:unique_supplement/core/theme/app_theme.dart';
import 'package:unique_supplement/core/theme/theme_cubit/theme_cubit.dart';
import 'package:unique_supplement/core/utiles/app_router.dart';
import 'package:unique_supplement/features/cart/presentation/manger/cubit/cart_cubit.dart';
import 'package:unique_supplement/features/fav/presentation/manger/fav_cubit/fav_cubit.dart';

class SehtAdam extends StatelessWidget {
  const SehtAdam({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeCubit()..loadTheme()),
        BlocProvider(create: (context) => LanguageCubit()..loadLanguage()),
        BlocProvider(create: (context) => FavCubit()..loadFavorites()),
        BlocProvider(create: (context) => CartCubit()..loadCart()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          return BlocBuilder<LanguageCubit, LanguageState>(
            builder: (context, languageState) {
              ThemeMode currentThemeMode = ThemeMode.system;
              if (themeState is ThemeChanged) {
                currentThemeMode = themeState.themeMode;
              }

              Locale currentLocale = const Locale('ar');
              if (languageState is LanguageChanged) {
                currentLocale = languageState.locale;
              }

              return ScreenUtilInit(
                designSize: const Size(375, 812),
                minTextAdapt: true,
                splitScreenMode: true,
                child: MaterialApp.router(
                  debugShowCheckedModeBanner: false,
                  routerConfig: AppRouter.router,
                  theme: AppTheme.lightTheme,
                  darkTheme: AppTheme.darkTheme,
                  themeMode: currentThemeMode,

                  locale: currentLocale,
                  supportedLocales: const [Locale('ar'), Locale('en')],
                  localizationsDelegates: const [
                    AppLocalizations.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],

                  builder: (context, child) {
                    return Directionality(
                      textDirection:
                          currentLocale.languageCode == 'ar'
                              ? TextDirection.rtl
                              : TextDirection.ltr,
                      child: child!,
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
