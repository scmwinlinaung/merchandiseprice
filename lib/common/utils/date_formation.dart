import 'package:intl/intl.dart';

class DateFormation {
DateTime convertStringToYYYYMMDDHHMMSS(String dateString) {
  try {
    String cleaned = dateString.trim();
    DateTime dateTime = DateTime.parse(cleaned);
    return dateTime.toLocal();
  } catch (e) {
    print("❌ Parsing error: $e");
    return DateTime.now();
  }
}

  DateTime convertStringToYYYYMMDD(String dateString) {
    try {
      DateTime dateTime = DateTime.parse(dateString);
      return dateTime.toLocal();
    } catch (e) {
      return DateTime.now();
    }
  }

  DateTime generateSpecifiedDaysBefore(String date) {
    DateTime parsedDate = DateTime.parse(date);
    DateTime specifiedDaysBefore = parsedDate.subtract(const Duration(days: 5));
    return specifiedDaysBefore;
  }

  String convertDateToYYYYMMDDString(DateTime dateTime) {
    return DateFormat("yyyy-MM-dd").format(dateTime.toLocal());
  }

  String convertDateToYYYYMMDDHHMMSSString(DateTime dateTime) {
    dateTime = dateTime.toLocal();
    return "${dateTime.year}-${dateTime.month}-${dateTime.day} ${dateTime.hour}:${dateTime.minute}:${dateTime.second}";
  }

  String convert24HourFormatTo12Hour(String time) {
    List<String> splittedTime = time.split(":");
    int hour = int.tryParse(splittedTime[0])!;
    if (hour >= 12) {
      hour = hour % 12;
      return "$hour:${splittedTime[1]}:${splittedTime[2]} PM";
    } else {
      return "$hour:${splittedTime[1]}:${splittedTime[2]} AM";
    }
  }

  int daysInCurrentMonth() {
    DateTime now = DateTime.now();
    // Move to the first day of the next month
    DateTime firstDayOfNextMonth = DateTime(now.year, now.month + 1, 1);
    // Subtract one day to get the last day of the current month
    DateTime lastDayOfCurrentMonth =
        firstDayOfNextMonth.subtract(const Duration(days: 1));
    return lastDayOfCurrentMonth.day;
  }

  String getMonthName(int month) {
    List<String> monthNames = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];

    return monthNames[month - 1];
  }
}
