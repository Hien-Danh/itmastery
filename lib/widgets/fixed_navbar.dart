import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FixedNavbar extends StatelessWidget {
  final String activeRoute;
  const FixedNavbar({super.key, required this.activeRoute});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navIcon(context, Icons.home_filled, '/home'),
          _navIcon(context, Icons.play_circle_fill, '/library'),
          const Icon(Icons.people, color: AppColors.textSecondary), // Community placeholder
          _navIcon(context, Icons.person, '/profile'),
        ],
      ),
    );
  }

  Widget _navIcon(BuildContext context, IconData icon, String route) {
    bool isActive = activeRoute == route;
    return IconButton(
      icon: Icon(icon, color: isActive ? AppColors.primary : AppColors.textSecondary),
      onPressed: () {
        if (!isActive) Navigator.pushReplacementNamed(context, route);
      },
    );
  }
}