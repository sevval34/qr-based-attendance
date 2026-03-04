import 'package:flutter/material.dart';
import 'models/course_attendance.dart';

class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  // Backend gelene kadar mock veri
  List<CourseAttendance> _mockCourses() {
    return const [
      CourseAttendance(courseName: 'Veri Yapıları', attended: 6, total: 8),
      CourseAttendance(courseName: 'Bilgi Güvenliği', attended: 4, total: 8),
      CourseAttendance(courseName: 'BLM497 Proje Tasarımı', attended: 7, total: 7),
      CourseAttendance(courseName: 'Algoritma Analizi', attended: 3, total: 8),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final courses = _mockCourses();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Derslerim'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: courses.length,
        itemBuilder: (context, i) {
          final c = courses[i];

          // Katılım düşükse kırmızıya yaklaştır
          final progressColor =
          c.percent < 60 ? Colors.red : Theme.of(context).colorScheme.primary;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    c.courseName,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${c.attended} / ${c.total} katılım'),
                      Text('%${c.percent}'),
                    ],
                  ),

                  const SizedBox(height: 8),

                  LinearProgressIndicator(
                    value: c.ratio,
                    minHeight: 8,
                    color: progressColor,
                    backgroundColor: Colors.grey.shade300,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}