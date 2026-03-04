class UpcomingLesson {
  final String courseName;
  final String instructor;
  final String location;
  final DateTime startTime;
  final DateTime endTime;

  const UpcomingLesson({
    required this.courseName,
    required this.instructor,
    required this.location,
    required this.startTime,
    required this.endTime,
  });
}