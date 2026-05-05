import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import 'offline_manager_screen.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Tiêu đề
              Text(
                'Library',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 16),

              // 2. Thanh tìm kiếm trung tâm
              _buildSearchBar(),
              const SizedBox(height: 24),

              // 3. Banner Quản lý Offline
              _buildOfflineBanner(context),
              const SizedBox(height: 32),

              // 4. Mục tiếp tục học (Continue Learning)
              _buildSectionHeader('Continue Learning', 'View all'),
              const SizedBox(height: 16),
              _buildProgressCard(
                'Python Logic & Functions',
                '15 MINS REMAINING',
                0.65, // Tiến độ 65%
                'INTERMEDIATE',
                AppColors.primary,
              ),
              const SizedBox(height: 24),

              // 5. Đề xuất cá nhân hóa (Recommended)
              Text(
                'Recommended for You',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              _buildSpecializationCard(),
              const SizedBox(height: 24),

              // 6. Danh sách bài học nhanh
              _buildSimpleCourseTile('Cloud Arch. Essentials', '45 MINS', 'ADVANCED'),
              _buildSimpleCourseTile('Cybersecurity Basics', '20 MINS', 'BEGINNER'),
              _buildSimpleCourseTile('Advanced SQL Queries', '12 MINS', 'INTERMEDIATE'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: 'Search lessons, tracks, tools...',
        hintStyle: const TextStyle(color: AppColors.textMuted),
        prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
        filled: true,
        fillColor: AppColors.card,
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildOfflineBanner(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          const Icon(Icons.download_done_rounded, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    'Offline Lessons',
                    style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)
                ),
                Text(
                    '3 courses available offline',
                    style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 12)
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const OfflineManagerScreen())
              );
            },
            child: const Text(
                'MANAGE',
                style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
            title,
            style: GoogleFonts.inter(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)
        ),
        GestureDetector(
          onTap: () {},
          child: Text(
              action,
              style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)
          ),
        ),
      ],
    );
  }

  Widget _buildProgressCard(String title, String time, double progress, String level, Color color) {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                  level,
                  style: GoogleFonts.inter(color: color, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)
              ),
              Text(
                  '${(progress * 100).toInt()}%',
                  style: GoogleFonts.inter(color: color, fontWeight: FontWeight.bold)
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
              title,
              style: GoogleFonts.inter(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)
          ),
          const SizedBox(height: 4),
          Text(time, style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 12)),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: AppColors.bg,
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecializationCard() {
    return Container(
      width: double.infinity,
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1550751827-4bd374c3f58b?auto=format&fit=crop&q=80&w=600'), // Ảnh thực tế cho Ethical Hacking
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [Colors.black.withOpacity(0.9), Colors.transparent],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
              child: const Text(
                  'SPECIALIZATION',
                  style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)
              ),
            ),
            const SizedBox(height: 12),
            Text(
                'Ethical Hacking 101',
                style: GoogleFonts.inter(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)
            ),
            Text(
                'Master the art of defense.',
                style: GoogleFonts.inter(color: Colors.white70, fontSize: 14)
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSimpleCourseTile(String title, String time, String level) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder.withOpacity(0.5)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    title,
                    style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600)
                ),
                Text(
                    '$time • $level',
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, color: AppColors.textMuted, size: 14),
        ],
      ),
    );
  }
}