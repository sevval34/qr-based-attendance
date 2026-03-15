import '../models/course_attendance.dart';

class CoursesService {
  List<CourseAttendance> getCourses() {
    return const [
      CourseAttendance(courseName: 'Veri Yapıları', attended: 6, total: 8),
      CourseAttendance(courseName: 'Bilgi Güvenliği', attended: 4, total: 8),
      CourseAttendance(courseName: 'BLM497 Proje Tasarımı', attended: 7, total: 7),
      CourseAttendance(courseName: 'Algoritma Analizi', attended: 3, total: 8),
    ];
  }
}