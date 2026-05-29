import 'package:flutter/material.dart';
import 'package:flutter_application_1/l10n/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final i18n = AppLocalizations.of(context)!;

    return Center(
      child: Text(i18n.helloWorld),
    );
  }
}
