import 'package:flutter/material.dart';
import '../../dashboard/ui/dashboard_page.dart';
import '../../courses/ui/courses_page.dart';
import '../../announcements/ui/announcements_page.dart';
import '../../profile/profile_page.dart';
import '../../scanner/qr_scanner_page.dart';
import '../widgets/home_bottom_bar.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  final _pages = const [
    DashboardPage(),
    CoursesPage(),
    AnnouncementsPage(),
    ProfilePage(),
  ];

  void _openScanner() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const QrScannerPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: _openScanner,
        child: const Icon(Icons.qr_code_scanner),
      ),
      bottomNavigationBar: HomeBottomBar(
        index: _index,
        onSelect: (i) => setState(() => _index = i),
      ),
    );
  }
}