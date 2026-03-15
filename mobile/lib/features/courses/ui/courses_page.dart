import 'package:flutter/material.dart';
import '../models/course_attendance.dart';
import '../service/courses_service.dart';
import '../widgets/course_attendance_tile.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';

class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CourseAttendance> courses = CoursesService().getCourses();

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.attendanceStatus),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: courses.length,
        itemBuilder: (context, i) {
          final course = courses[i];

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: CourseAttendanceTile(course: course),
          );
        },
      ),
    );
  }
}