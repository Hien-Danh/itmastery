import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart'; // Đảm bảo đã add package provider
import '../../theme/app_theme.dart';
import '../../models/language_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lấy instance của LanguageProvider
    final lang = Provider.of<LanguageProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
            lang.getText('Cài đặt', 'Settings'),
            style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 18)
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: [
          // --- ACCOUNT SECTION ---
          _buildSectionHeader(lang.getText('TÀI KHOẢN', 'ACCOUNT')),
          _buildTile(
              lang.getText('Thông tin cá nhân', 'Personal Information'),
              Icons.person_outline
          ),
          _buildTile(
              lang.getText('Bảo mật & Mật khẩu', 'Security & Password'),
              Icons.lock_outline
          ),

          const SizedBox(height: 32),

          // --- LEARNING PREFERENCES ---
          _buildSectionHeader(lang.getText('TÙY CHỌN HỌC TẬP', 'LEARNING PREFERENCES')),
          _buildTile(
              lang.getText('Vai trò hiện tại', 'Current Persona'),
              Icons.psychology_outlined,
              subtitle: 'University Student'
          ),
          _buildTile(
              lang.getText('Mục tiêu hàng ngày', 'Daily Goal'),
              Icons.flag_outlined,
              subtitle: lang.getText('30 phút/ngày', '30 mins/day')
          ),

          const SizedBox(height: 32),

          // --- APP SETTINGS ---
          _buildSectionHeader(lang.getText('CÀI ĐẶT ỨNG DỤNG', 'APP SETTINGS')),

          // Mục chuyển đổi Ngôn ngữ (Mới thêm vào)
          _buildLanguageTile(context, lang),

          _buildToggleTile(
              lang.getText('Chế độ tối', 'Dark Mode'),
              Icons.dark_mode_outlined,
              true
          ),
          _buildToggleTile(
              lang.getText('Thông báo đẩy', 'Push Notifications'),
              Icons.notifications_none_rounded,
              true
          ),
          _buildTile(
              lang.getText('Quản lý Ngoại tuyến', 'Offline Manager'),
              Icons.cloud_download_outlined,
              subtitle: lang.getText('Đã lưu 3 khóa học', '3 courses saved')
          ),

          const SizedBox(height: 40),

          // --- FOOTER ---
          Center(
            child: TextButton(
              onPressed: () {},
              child: Text(
                  lang.getText('Đăng xuất', 'Sign Out'),
                  style: const TextStyle(color: AppColors.error, fontWeight: FontWeight.bold)
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
              child: Text(
                  'v2.4.0-stable',
                  style: TextStyle(color: AppColors.textMuted, fontSize: 10)
              )
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title,
        style: GoogleFonts.inter(
            color: AppColors.textMuted,
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2
        ),
      ),
    );
  }

  Widget _buildTile(String title, IconData icon, {String? subtitle}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder.withOpacity(0.5)),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary, size: 22),
        title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 15)),
        subtitle: subtitle != null
            ? Text(subtitle, style: const TextStyle(color: AppColors.textMuted, fontSize: 12))
            : null,
        trailing: const Icon(Icons.chevron_right, color: AppColors.textMuted, size: 20),
      ),
    );
  }

  Widget _buildToggleTile(String title, IconData icon, bool value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder.withOpacity(0.5)),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary, size: 22),
        title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 15)),
        trailing: Switch(
          value: value,
          onChanged: (v) {},
          activeColor: AppColors.primary,
          activeTrackColor: AppColors.primary.withOpacity(0.2),
        ),
      ),
    );
  }

  Widget _buildLanguageTile(BuildContext context, LanguageProvider lang) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder.withOpacity(0.5)),
      ),
      child: ListTile(
        leading: const Icon(Icons.language, color: AppColors.primary, size: 22),
        title: Text(
            lang.getText('Ngôn ngữ', 'Language'),
            style: const TextStyle(color: Colors.white, fontSize: 15)
        ),
        subtitle: Text(
            lang.isEnglish ? 'English' : 'Tiếng Việt',
            style: const TextStyle(color: AppColors.textMuted, fontSize: 12)
        ),
        trailing: Switch(
          value: lang.isEnglish,
          onChanged: (value) => lang.toggleLanguage(),
          activeColor: AppColors.primary,
          activeTrackColor: AppColors.primary.withOpacity(0.2),
        ),
      ),
    );
  }
}