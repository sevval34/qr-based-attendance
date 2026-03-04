import 'package:flutter/material.dart';
import 'models/upcoming_lesson.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  // Backend gelene kadar mock veri
  List<UpcomingLesson> _mockUpcoming() {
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

  String _two(int n) => n.toString().padLeft(2, '0');

  String _formatTimeRange(DateTime s, DateTime e) =>
      '${_two(s.hour)}:${_two(s.minute)} - ${_two(e.hour)}:${_two(e.minute)}';

  String _formatDate(DateTime d) => '${_two(d.day)}.${_two(d.month)}.${d.year}';

  @override
  Widget build(BuildContext context) {
    final lessons = _mockUpcoming();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ana Ekran'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Yaklaşan Dersler',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),

          if (lessons.isEmpty)
            _EmptyState()
          else
            ...lessons.map((l) => _LessonCard(
              lesson: l,
              dateText: _formatDate(l.startTime),
              timeText: _formatTimeRange(l.startTime, l.endTime),
            )),
        ],
      ),
    );
  }
}

class _LessonCard extends StatelessWidget {
  final UpcomingLesson lesson;
  final String dateText;
  final String timeText;

  const _LessonCard({
    required this.lesson,
    required this.dateText,
    required this.timeText,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              lesson.courseName,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),

            _RowInfo(icon: Icons.calendar_today, text: dateText),
            const SizedBox(height: 6),
            _RowInfo(icon: Icons.schedule, text: timeText),
            const SizedBox(height: 6),
            _RowInfo(icon: Icons.person, text: lesson.instructor),
            const SizedBox(height: 6),
            _RowInfo(icon: Icons.location_on, text: lesson.location),
          ],
        ),
      ),
    );
  }
}

class _RowInfo extends StatelessWidget {
  final IconData icon;
  final String text;

  const _RowInfo({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Theme.of(context).colorScheme.primary),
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

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: const [
            Icon(Icons.info_outline),
            SizedBox(width: 10),
            Expanded(child: Text('Yaklaşan ders bulunamadı.')),
          ],
        ),
      ),
    );
  }
}