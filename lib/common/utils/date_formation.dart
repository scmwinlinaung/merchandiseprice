class DateFormation {
  DateTime convertStringToYYYYMMDDHHMMSS(String dateString) {
    try {
      DateTime dateTime = DateTime.parse(dateString);
      return dateTime;
    } catch (e) {
      return DateTime.now();
    }
  }

  DateTime generateSpecifiedDaysLater(int days) {
    DateTime now = DateTime.now();
    DateTime specifiedDaysBefore = now.subtract(Duration(days: days));
    return specifiedDaysBefore;
  }

  String convertDateToYYYYMMDDHHMMSSString(DateTime dateTime) {
    return "${dateTime.year}-${dateTime.month}-${dateTime.day} ${dateTime.hour}:${dateTime.minute}:${dateTime.second}";
  }
}
