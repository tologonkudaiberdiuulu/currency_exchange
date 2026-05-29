import 'package:currency_exchange/app/home_page.dart';
import 'package:currency_exchange/core/di/injection.dart';
import 'package:currency_exchange/core/localization/app_localizations_setup.dart';
import 'package:currency_exchange/core/localization/locale_bloc/locale_bloc.dart';
import 'package:currency_exchange/core/theme/app_theme.dart';
import 'package:currency_exchange/core/theme/theme_bloc/theme_bloc.dart';
import 'package:currency_exchange/features/converter/presentation/bloc/converter_bloc.dart';
import 'package:currency_exchange/features/history/presentation/bloc/history_bloc.dart';
import 'package:currency_exchange/features/rates/presentation/bloc/rates_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const CurrencyExchangeApp());
}

class CurrencyExchangeApp extends StatelessWidget {
  const CurrencyExchangeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LocaleBloc>(
          create: (_) => getIt<LocaleBloc>()..add(const LocaleEvent.started()),
        ),
        BlocProvider<ThemeBloc>(create: (_) => getIt<ThemeBloc>()),
      ],
      child: BlocBuilder<LocaleBloc, LocaleState>(
        builder: (context, localeState) {
          if (localeState is! LocaleReady) {
            return const MaterialApp(
              debugShowCheckedModeBanner: false,
              home: Scaffold(body: Center(child: CircularProgressIndicator())),
            );
          }

          return MultiBlocProvider(
            providers: [
              BlocProvider<RatesBloc>(create: (_) => getIt<RatesBloc>()),
              BlocProvider<ConverterBloc>(
                create: (_) => getIt<ConverterBloc>(),
              ),
              BlocProvider<HistoryBloc>(create: (_) => getIt<HistoryBloc>()),
            ],
            child: BlocBuilder<ThemeBloc, ThemeState>(
              builder: (context, themeState) => MaterialApp(
                title: 'SomExchange',
                debugShowCheckedModeBanner: false,
                locale: localeState.locale,
                supportedLocales: AppLocalizationsSetup.supportedLocales,
                localizationsDelegates:
                    AppLocalizationsSetup.localizationsDelegates,
                localeResolutionCallback:
                    AppLocalizationsSetup.localeResolutionCallback,
                theme: AppTheme.light,
                darkTheme: AppTheme.dark,
                themeMode: themeState.mode,
                home: const HomePage(),
              ),
            ),
          );
        },
      ),
    );
  }
}
