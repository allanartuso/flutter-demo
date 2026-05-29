import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/utils/date/date_utils.dart';
import 'package:flutter_application_1/l10n/app_localizations.dart';

class DateDifference extends StatelessWidget {
  final String date;

  const DateDifference({
    super.key,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    final i18n = AppLocalizations.of(context)!;

    final difference = isoDateDifferenceFromNow(date);

    String text = i18n.date_difference_just_now;
    if (difference.inDays > 365) {
      text = '${difference.inDays ~/ 365} ${i18n.date_difference_years_ago}';
    } else if (difference.inDays > 30) {
      text = '${difference.inDays ~/ 30} ${i18n.date_difference_months_ago}';
    } else if (difference.inDays > 0) {
      text = '${difference.inDays} ${i18n.date_difference_days_ago}';
    } else if (difference.inHours > 0) {
      text = '${difference.inHours} ${i18n.date_difference_hours_ago}';
    } else if (difference.inMinutes > 0) {
      text = '${difference.inMinutes} ${i18n.date_difference_minutes_ago}';
    } else if (difference.inSeconds > 0) {
      text = '${difference.inSeconds} ${i18n.date_difference_seconds_ago}';
    }

    return Text(
      text,
    );
  }
}
