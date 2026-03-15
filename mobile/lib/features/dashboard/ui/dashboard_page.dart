import 'package:flutter/material.dart';
import '../service/dashboard_service.dart';
import '../widgets/lesson_card.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/custom_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final lessons = DashboardService().getUpcomingLessons();

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.home),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            AppStrings.upcomingLessons,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          if (lessons.isEmpty)
            const _EmptyState()
          else
            ...lessons.map(
                  (lesson) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: LessonCard(lesson: lesson),
              ),
            ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const CustomCard(
      child: Row(
        children: [
          Icon(Icons.info_outline),
          SizedBox(width: 10),
          Expanded(
            child: Text('Yaklaşan ders bulunamadı.'),
          ),
        ],
      ),
    );
  }
}