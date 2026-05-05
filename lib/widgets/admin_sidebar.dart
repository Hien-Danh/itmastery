import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AdminSidebar extends StatelessWidget {
  final String activeRoute;
  const AdminSidebar({super.key, required this.activeRoute});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      color: AppColors.card,
      child: Column(
        children: [
          const DrawerHeader(child: Center(child: Text('IT-ADMIN', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20)))),
          _menuItem(context, 'Dashboard', Icons.dashboard_rounded, '/admin-dashboard'),
          _menuItem(context, 'Courses', Icons.menu_book_rounded, '/admin-courses'),
          _menuItem(context, 'Users', Icons.people_alt_rounded, '/admin-users'),
          _menuItem(context, 'Analytics', Icons.analytics_rounded, '/admin-analytics'),
          _menuItem(context, 'System Health', Icons.monitor_heart_rounded, '/admin-health'),
          const Spacer(),
          ListTile(
            leading: const Icon(Icons.logout_rounded, color: AppColors.error),
            title: const Text('Exit Admin', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.bold)),
            onTap: () => Navigator.pushReplacementNamed(context, '/home'),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _menuItem(BuildContext context, String title, IconData icon, String route) {
    bool isActive = activeRoute == route;
    return ListTile(
      onTap: () => isActive ? null : Navigator.pushReplacementNamed(context, route),
      leading: Icon(icon, color: isActive ? AppColors.primary : AppColors.textSecondary),
      title: Text(title, style: TextStyle(color: isActive ? Colors.white : AppColors.textSecondary, fontWeight: isActive ? FontWeight.bold : FontWeight.normal)),
      selected: isActive,
      selectedTileColor: AppColors.primary.withOpacity(0.05),
    );
  }
}