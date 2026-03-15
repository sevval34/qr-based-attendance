import '../models/upcoming_lesson.dart';

class DashboardService {
  List<UpcomingLesson> getUpcomingLessons() {
    final now = DateTime.now();

    return [
      UpcomingLesson(
        courseName: 'Veri Yapıları',
        instructor: 'Dr. Öğr. Üyesi İrem Şenyer Yapıcı',
        location: 'Müh. Fak. D-203',
        startTime: DateTime(now.year, now.month, now.day, 10, 0),
        endTime: DateTime(now.year, now.month, now.day, 11, 40),
      ),
      UpcomingLesson(
        courseName: 'Bilgi Güvenliği',
        instructor: 'Dr. Öğr. Üyesi ...',
        location: 'Müh. Fak. B-101',
        startTime: DateTime(now.year, now.month, now.day, 13, 0),
        endTime: DateTime(now.year, now.month, now.day, 14, 40),
      ),
      UpcomingLesson(
        courseName: 'BLM497 Proje Tasarımı',
        instructor: 'Danışman: ...',
        location: 'Online / Lab',
        startTime: DateTime(now.year, now.month, now.day + 1, 9, 0),
        endTime: DateTime(now.year, now.month, now.day + 1, 10, 40),
      ),
    ];
  }
}