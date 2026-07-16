class DateUtilsHelper {
  static String formatToday(DateTime now) {
    return "${_weekDay(now.weekday)}, ${now.day} ${_month(now.month)}";
  }

  static String _weekDay(int day) {
    const days = ["MON", "TUE", "WED", "THU", "FRI", "SAT", "SUN"];
    return days[day - 1];
  }

  static String _month(int month) {
    const months = [
      "JAN",
      "FEB",
      "MAR",
      "APR",
      "MAY",
      "JUN",
      "JUL",
      "AUG",
      "SEP",
      "OCT",
      "NOV",
      "DEC",
    ];
    return months[month - 1];
  }
}
