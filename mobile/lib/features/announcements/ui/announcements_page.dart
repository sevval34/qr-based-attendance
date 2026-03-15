import 'package:flutter/material.dart';
import '../models/announcement.dart';
import '../service/announcements_service.dart';
import '../widgets/announcement_tile.dart';
import 'announcement_detail_page.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';

class AnnouncementsPage extends StatelessWidget {
  const AnnouncementsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Announcement> announcements =
    AnnouncementsService().getAnnouncements();

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.announcements),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: announcements.length,
        itemBuilder: (context, i) {
          final announcement = announcements[i];

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: AnnouncementTile(
              announcement: announcement,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AnnouncementDetailPage(
                      announcement: announcement,
                    ),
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