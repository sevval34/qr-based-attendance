import 'package:flutter/material.dart';
import '../models/upcoming_lesson.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/date_format.dart';
import '../../../core/widgets/custom_card.dart';

class LessonCard extends StatelessWidget {
  final UpcomingLesson lesson;

  const LessonCard({
    super.key,
    required this.lesson,
  });

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            lesson.courseName,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          _RowInfo(
            icon: Icons.calendar_today,
            text: DateFormatUtil.smartDate(lesson.startTime),
          ),

          const SizedBox(height: 6),

          _RowInfo(
            icon: Icons.schedule,
            text: DateFormatUtil.timeRange(
              lesson.startTime,
              lesson.endTime,
            ),
          ),

          const SizedBox(height: 6),

          _RowInfo(
            icon: Icons.person,
            text: lesson.instructor,
          ),

          const SizedBox(height: 6),

          _RowInfo(
            icon: Icons.location_on,
            text: lesson.location,
          ),
        ],
      ),
    );
  }
}

class _RowInfo extends StatelessWidget {
  final IconData icon;
  final String text;

  const _RowInfo({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}