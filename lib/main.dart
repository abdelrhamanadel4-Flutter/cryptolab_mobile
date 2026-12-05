import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cryptolab_mobile/core/l10n/app_locale_cubit.dart';
import 'package:cryptolab_mobile/core/di/injection.dart';
import 'package:cryptolab_mobile/core/firebase/firebase_bootstrap.dart';
import 'package:cryptolab_mobile/core/theming/app_theme.dart';
import 'package:cryptolab_mobile/core/theming/app_theme_cubit.dart';
import 'package:cryptolab_mobile/core/theming/app_theme_enum.dart';
import 'package:cryptolab_mobile/core/routing/routes.dart';
import 'package:cryptolab_mobile/core/routing/main_shell.dart';
import 'package:cryptolab_mobile/features/home/presentation/home_screen.dart';
import 'package:cryptolab_mobile/features/progress/presentation/cubit/progress_cubit.dart';
import 'package:cryptolab_mobile/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cryptolab_mobile/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseBootstrap.initialize();
  configureDependencies();
  final themeCubit = AppThemeCubit();
  await themeCubit.loadSavedTheme();
  final localeCubit = AppLocaleCubit();
  await localeCubit.loadSavedLocale();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider.value(value: themeCubit),
        BlocProvider.value(value: localeCubit),
        BlocProvider.value(value: getIt<AuthCubit>()),
        BlocProvider(create: (_) => NavCubit()),
        BlocProvider.value(value: getIt<ProgressCubit>()),
      ],
      child: const CryptoLabApp(),
    ),
  );
}

class CryptoLabApp extends StatelessWidget {
  const CryptoLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => BlocBuilder<AppThemeCubit, AppThemeEnum>(
        builder: (context, theme) => BlocBuilder<AppLocaleCubit, Locale>(
          builder: (context, locale) => MaterialApp(
            title: 'CryptoLab',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: theme == AppThemeEnum.dark
                ? ThemeMode.dark
                : ThemeMode.light,
            home: const MainShell(requireLogin: false, child: HomeScreen()),
            onGenerateRoute: Routes.onGenerate,
            initialRoute: Routes.splash,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            supportedLocales: const [Locale('en'), Locale('ar')],
            locale: locale,
          ),
        ),
      ),
    );
  }
}
