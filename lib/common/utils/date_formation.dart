import 'package:intl/intl.dart';

class DateFormation {
  DateTime convertStringToYYYYMMDDHHMMSS(String dateString) {
    try {
      DateTime dateTime = DateFormat("yyyy-MM-dd").parse(dateString);
      return dateTime;
    } catch (e) {
      return DateTime.now();
    }
  }

  DateTime convertStringToYYYYMMDD(String dateString) {
    try {
      DateTime dateTime = DateTime.parse(dateString);
      return dateTime;
    } catch (e) {
      return DateTime.now();
    }
  }

  DateTime generateSpecifiedDaysBefore(int days) {
    DateTime now = DateTime.now();
    DateTime specifiedDaysBefore = now.subtract(Duration(days: days));
    return specifiedDaysBefore;
  }

  String convertDateToYYYYMMDDString(DateTime dateTime) {
    return DateFormat("yyyy-MM-dd").format(dateTime);
  }

  String convertDateToYYYYMMDDHHMMSSString(DateTime dateTime) {
    return "${dateTime.year}-${dateTime.month}-${dateTime.day} ${dateTime.hour}:${dateTime.minute}:${dateTime.second}";
  }
}
