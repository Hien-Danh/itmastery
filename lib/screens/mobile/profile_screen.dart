import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../models/user_role.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // 1. Header & Avatar
              _buildProfileHeader(),
              const SizedBox(height: 32),

              // 2. Stats Grid
              Row(
                children: [
                  _buildStatItem('EXPERIENCE', '1,250 XP'),
                  _buildStatItem('STREAK', '7 Days'),
                  _buildStatItem('COURSES', '12'),
                ],
              ),
              const SizedBox(height: 32),

              // 3. Achievements Section
              _buildSectionHeader('Achievements', 'View All'),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildBadgeIcon('RAM Architect', Icons.memory),
                  _buildBadgeIcon('Logic Master', Icons.psychology),
                  _buildBadgeIcon('Kernel Hero', Icons.settings_input_component),
                  _buildBadgeIcon('Sec-Protocol', Icons.security),
                ],
              ),
              const SizedBox(height: 32),

              // 4. Project Progress
              _buildProjectProgressCard(),
              const SizedBox(height: 32),

              // 5. Menu Items - TUI ĐÃ THÊM NÚT SWITCH Ở ĐÂY
              _buildMenuTile('Edit Profile', Icons.person_outline),

              _buildMenuTile('Subscription', Icons.star_outline, () {
                Navigator.pushNamed(context, '/subscription');
              }),

              // NÚT CHUYỂN QUYỀN TRÌNH DIỄN CHO SẾP
              _buildMenuTile(
                  'Switch to Admin View',
                  Icons.admin_panel_settings_outlined,
                      () {
                    setState(() {
                      // Chuyển sang quyền Admin để "vượt rào" Access Denied
                      AppSession.currentUserRole = UserRole.admin;
                    });
                    // Giờ Navigator sẽ đưa ông thẳng vào Dashboard mà không bị chặn
                    Navigator.pushNamed(context, '/admin-dashboard');
                  }
              ),

              _buildMenuTile('Settings', Icons.settings_outlined, () {
                Navigator.pushNamed(context, '/settings');
              }),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildFixedNavbar(context),
    );
  }

  // --- GIỮ NGUYÊN CÁC WIDGET PHỤ CỦA ÔNG ---

  Widget _buildProfileHeader() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage('https://via.placeholder.com/150'),
            ),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
              child: const Icon(Icons.verified, color: Colors.white, size: 20),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text('Hello, Coder!', style: GoogleFonts.inter(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
        Text('Junior Developer', style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 14)),
      ],
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(label, style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 4),
          Text(value, style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: GoogleFonts.inter(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        Text(action, style: const TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildBadgeIcon(String label, IconData icon) {
    return Column(
      children: [
        Container(
          width: 60, height: 60,
          decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(15)),
          child: Icon(icon, color: AppColors.primary, size: 28),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 10)),
      ],
    );
  }

  Widget _buildProjectProgressCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Project Progress', style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Handwritten Digit Classifier', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              Text('85%', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: 0.85,
            backgroundColor: AppColors.bg,
            valueColor: const AlwaysStoppedAnimation(AppColors.primary),
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuTile(String title, IconData icon, [VoidCallback? onTap]) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap ?? () {},
        leading: Icon(icon, color: AppColors.textSecondary),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        trailing: const Icon(Icons.chevron_right, color: AppColors.textMuted),
        tileColor: AppColors.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildFixedNavbar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(icon: const Icon(Icons.home_outlined, color: AppColors.textSecondary), onPressed: () => Navigator.pushNamed(context, '/home')),
          IconButton(icon: const Icon(Icons.play_circle_outline, color: AppColors.textSecondary), onPressed: () => Navigator.pushNamed(context, '/library')),
          const Icon(Icons.people_outline, color: AppColors.textSecondary),
          const Icon(Icons.person, color: AppColors.primary),
        ],
      ),
    );
  }
}