import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_admin/l10n/app_translations.dart';
import 'package:humhum_admin/misc/app_theme.dart';
import 'package:humhum_admin/misc/const.dart';
import 'package:humhum_admin/misc/routes.dart';
import 'package:humhum_admin/screens/account/login_screen.dart';
import 'package:humhum_admin/screens/home/home_screen.dart';
import 'package:humhum_admin/screens/splash_screen.dart';
import 'package:humhum_admin/services/account_api_service.dart';
import 'package:humhum_admin/services/api_service.dart';
import 'package:humhum_admin/services/app_theme_service.dart';
import 'package:humhum_admin/services/data_api_service.dart';
import 'package:humhum_admin/services/firebase_services.dart';
import 'package:humhum_admin/services/location_service.dart';
import 'package:humhum_admin/services/orders_api_service.dart';
import 'package:humhum_admin/stores/application_store.dart';

class HumHumAdmin extends StatefulWidget {
  final String language;

  const HumHumAdmin({required this.language, super.key});

  @override
  State<HumHumAdmin> createState() => _HumHumAdmin();
}

class _HumHumAdmin extends State<HumHumAdmin> with AutomaticKeepAliveClientMixin<HumHumAdmin> {
  late final _appTheme = GetIt.instance.get<AppThemeService>();
  late final _applicationStore = GetIt.instance.get<ApplicationStore>();

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return MaterialApp(
      navigatorKey: _applicationStore.navigatorKey,
      restorationScopeId: "humhum_operations_app",
      onGenerateTitle: (BuildContext context) => AppTr.of(context).appName,
      theme: _appTheme.getTheme(),
      color: AppTheme.accent,
      initialRoute: Routes.splashScreen,
      onGenerateRoute: (RouteSettings settings) {
        final routes = <String, WidgetBuilder>{
          Routes.splashScreen: (context) => const SplashScreen(),
          Routes.loginScreen: (context) => const LoginScreen(),
          Routes.homeScreen: (context) => const HomeScreen(),
        };

        final WidgetBuilder builder = routes[settings.name]!;

        return MaterialPageRoute(builder: (context) => builder(context), settings: settings);
      },
      localizationsDelegates: AppTr.localizationsDelegates,
      supportedLocales: AppTr.supportedLocales,
      localeResolutionCallback: (deviceLocale, supportedLocales) {
        final Locale appLocale = Locale(widget.language);

        final bool isArabic = appLocale.toLanguageTag().toLowerCase().contains("ar");

        SchedulerBinding.instance.addPostFrameCallback((_) {
          setState(() {
            AppTheme.fontFamily = isArabic ? Fonts.balooBhaijaan2 : Fonts.poppins;
          });
        });

        return appLocale;
      },
      debugShowCheckedModeBanner: false,
    );
  }

  @override
  bool get wantKeepAlive => true;
}

void initializeServices() {
  GetIt.instance.registerLazySingleton<AccountApiService>(() => AccountApiService());
  GetIt.instance.registerLazySingleton<ApiService>(() => ApiService());
  GetIt.instance.registerLazySingleton<AppThemeService>(() => AppThemeService());
  GetIt.instance.registerLazySingleton<ApplicationStore>(() => ApplicationStore());
  GetIt.instance.registerLazySingleton<DataApiService>(() => DataApiService());
  GetIt.instance.registerLazySingleton<FirebaseServices>(() => FirebaseServices());
  GetIt.instance.registerLazySingleton<LocationService>(() => LocationService());
  GetIt.instance.registerLazySingleton<OrdersApiService>(() => OrdersApiService());
}
