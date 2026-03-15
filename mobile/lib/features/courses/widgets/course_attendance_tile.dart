import 'package:flutter/material.dart';
import '../models/course_attendance.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/custom_card.dart';

class CourseAttendanceTile extends StatelessWidget {
  final CourseAttendance course;

  const CourseAttendanceTile({
    super.key,
    required this.course,
  });

  @override
  Widget build(BuildContext context) {
    final progressColor = course.percent < 60
        ? AppColors.attendanceBad
        : AppColors.attendanceGood;

    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            course.courseName,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${course.attended} / ${course.total} katılım',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                '%${course.percent}',
                style: TextStyle(
                  color: progressColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: course.ratio,
              minHeight: 8,
              color: progressColor,
              backgroundColor: AppColors.primaryLight,
            ),
          ),
        ],
      ),
    );
  }
}