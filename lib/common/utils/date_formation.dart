class DateFormation {
  DateTime convertStringToYYYYMMDDHHMMSS(String dateString) {
    try {
      DateTime dateTime = DateTime.parse(dateString);
      return dateTime;
    } catch (e) {
      return DateTime.now();
    }
  }
}
