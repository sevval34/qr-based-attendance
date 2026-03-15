class DateFormatUtil {

  static String twoDigits(int n) {
    return n.toString().padLeft(2, '0');
  }

  /// 04.03.2026
  static String date(DateTime d) {
    return "${twoDigits(d.day)}.${twoDigits(d.month)}.${d.year}";
  }

  /// 14:05
  static String time(DateTime d) {
    return "${twoDigits(d.hour)}:${twoDigits(d.minute)}";
  }

  /// 10:00 - 11:40
  static String timeRange(DateTime start, DateTime end) {
    return "${time(start)} - ${time(end)}";
  }

  /// Bugün / Yarın / Tarih
  static String smartDate(DateTime d) {
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));

    final date = DateTime(d.year, d.month, d.day);

    if (date == today) {
      return "Bugün";
    }

    if (date == tomorrow) {
      return "Yarın";
    }

    return "${twoDigits(d.day)}.${twoDigits(d.month)}.${d.year}";
  }

}