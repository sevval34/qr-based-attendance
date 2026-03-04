class CourseAttendance {
  final String courseName;
  final int attended;
  final int total;

  const CourseAttendance({
    required this.courseName,
    required this.attended,
    required this.total,
  });

  double get ratio => total == 0 ? 0 : attended / total;
  int get percent => (ratio * 100).round();
}// TODO Implement this library.