import 'package:flutter/material.dart';
import 'models/announcement.dart';

class AnnouncementsPage extends StatelessWidget {
  const AnnouncementsPage({super.key});

  List<Announcement> _mockAnnouncements() {
    return [
      Announcement(
        title: 'QR Yoklama Sistemi Güncellendi',
        content:
        'Yeni QR kod doğrulama sistemi aktif edilmiştir. Yoklama alırken güncel uygulamayı kullandığınızdan emin olun.',
        date: DateTime(2025, 3, 5),
      ),
      Announcement(
        title: 'BLM497 Proje Sunum Tarihi',
        content:
        'BLM497 dersi proje sunumları 20 Mart tarihinde yapılacaktır. Sunum sıraları ders hocası tarafından duyurulacaktır.',
        date: DateTime(2025, 3, 3),
      ),
      Announcement(
        title: 'Bilgi Güvenliği Ödev',
        content:
        'Bilgi Güvenliği dersi için verilen ödevin son teslim tarihi 12 Mart olarak güncellenmiştir.',
        date: DateTime(2025, 3, 1),
      ),
    ];
  }

  String _formatDate(DateTime d) {
    return "${d.day}.${d.month}.${d.year}";
  }

  @override
  Widget build(BuildContext context) {
    final announcements = _mockAnnouncements();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Duyurular"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: announcements.length,
        itemBuilder: (context, i) {
          final a = announcements[i];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(a.title),
              subtitle: Text(_formatDate(a.date)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AnnouncementDetailPage(announcement: a),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class AnnouncementDetailPage extends StatelessWidget {
  final Announcement announcement;

  const AnnouncementDetailPage({super.key, required this.announcement});

  String _formatDate(DateTime d) {
    return "${d.day}.${d.month}.${d.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Duyuru Detayı"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              announcement.title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              _formatDate(announcement.date),
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Text(
              announcement.content,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}