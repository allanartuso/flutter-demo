import 'package:intl/intl.dart';

String formatDateTime(DateTime date, bool includeTime) =>
    DateFormat(includeTime ? 'dd/MM/yyyy HH:mm' : 'dd/MM/yyyy').format(date);

DateTime parseIsoDate(String isoDate) => DateTime.parse(isoDate).toLocal();

String formatIsoDate(String date, bool includeTime) =>
    formatDateTime(parseIsoDate(date), includeTime);

Duration isoDateDifferenceFromNow(String date) {
  return parseIsoDate(DateTime.now().toIso8601String())
      .difference(parseIsoDate(date));
}

String formatDate(String date) =>
    DateFormat('EEE d/M').format(DateTime.parse(date));

String formatFullDate(String date) =>
    DateFormat('d/M/y').format(DateTime.parse(date));

String formatTime(String date) =>
    DateFormat('HH:mm').format(DateTime.parse(date));
