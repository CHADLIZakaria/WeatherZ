import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:material_ui/material_ui.dart';

import 'package:weather/l10n/l10n.dart';
import 'package:weather/l10n/app_localizations.dart';
import 'package:weather/layouts/weather_layout.dart';
import 'package:weather/modules/on_permission/on_permission_screen.dart';
import 'package:weather/shared/bloc_observer.dart';
import 'package:weather/shared/constants/constants.dart';
import 'package:weather/shared/cubit/banner_ad_cubit.dart';
import 'package:weather/shared/cubit/cubit.dart';
import 'package:weather/shared/cubit/states.dart';
import 'package:weather/shared/network/local/cache_helper.dart';
import 'package:weather/shared/network/remote/dio_helper_custom.dart';
import 'layouts/cubit/cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  Bloc.observer = const AppBlocObserver();
  await dotenv.load();
  await CacheHelper.init();
  await initializeDateFormatting();
  DioHelper.init();
  Widget startScreen = const OnPermissionScreen();
  if (CacheHelper.getData(key: 'location') != null) {
    startScreen = const WeatherLayout();
  }
  runApp(MyApp(startScreen: startScreen));
}

class MyApp extends StatelessWidget {
  final Widget startScreen;

  const MyApp({super.key, required this.startScreen});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (BuildContext context) => AppCubit()..initSettings(),
        ),
        // WeatherCubit fetches the home data itself in its constructor.
        BlocProvider(
          create: (BuildContext context) => WeatherCubit()..addMyLocation()..initMyFavorites(),
        ),
        BlocProvider(
          create: (_) => BannerAdCubit()..loadBannerAd(context),
        ),
      ],
      child: BlocConsumer<AppCubit, AppStates>(
        listener: (BuildContext context, AppStates state) {},
        builder: (BuildContext context, AppStates state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            supportedLocales: L10n.all,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            locale: Locale(settingValue(idLang)),
            theme: ThemeData(
              fontFamily: 'Inter',
              textTheme: const TextTheme(
                labelMedium: TextStyle(color: Colors.white),
              ),
            ),
            home: startScreen,
          );
        },
      ),
    );
  }
}
