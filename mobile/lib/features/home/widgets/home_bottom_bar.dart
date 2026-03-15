import 'package:flutter/material.dart';
import 'home_nav_item.dart';
import '../../../core/constants/app_strings.dart';

class HomeBottomBar extends StatelessWidget {
  final int index;
  final ValueChanged<int> onSelect;

  const HomeBottomBar({
    super.key,
    required this.index,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              HomeNavItem(
                icon: Icons.home,
                label: AppStrings.home,
                selected: index == 0,
                onTap: () => onSelect(0),
              ),
              HomeNavItem(
                icon: Icons.menu_book,
                label: AppStrings.courses,
                selected: index == 1,
                onTap: () => onSelect(1),
              ),
              const SizedBox(width: 48),
              HomeNavItem(
                icon: Icons.campaign,
                label: AppStrings.announcements,
                selected: index == 2,
                onTap: () => onSelect(2),
              ),
              HomeNavItem(
                icon: Icons.person,
                label: AppStrings.profile,
                selected: index == 3,
                onTap: () => onSelect(3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}