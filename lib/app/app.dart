import 'package:flutter/material.dart';
import 'package:form_builder_validators/localization/l10n.dart';
import 'router.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_application_1/l10n/app_localizations.dart';
import 'package:flutter_application_1/shared/data-access/auth/auth_interceptor.dart';
import 'package:flutter_application_1/app/error_interceptor.dart';
import 'package:flutter_application_1/shared/data-access/rest/rest_service.dart';
import 'package:flutter_application_1/shared/utils/config/injection.dart';

class MyApp extends StatelessWidget {
  final ThemeData theme;
  final HttpService httpService = getIt<HttpService>();
  final AuthInterceptor authInterceptor = getIt<AuthInterceptor>();
  final ErrorInterceptor errorInterceptor = getIt<ErrorInterceptor>();

  MyApp({super.key, required this.theme}) {
    httpService.initHttpClient([authInterceptor, errorInterceptor], true);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routeInformationProvider: AppRouter.router.routeInformationProvider,
      routeInformationParser: AppRouter.router.routeInformationParser,
      routerDelegate: AppRouter.router.routerDelegate,
      debugShowCheckedModeBanner: false,
      theme: theme,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        FormBuilderLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'), // English
        Locale('es'), // Spanish
      ],
      locale: const Locale('en'),
    );
  }
}
