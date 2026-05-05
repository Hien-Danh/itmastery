import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';

class AchievementsGalleryScreen extends StatelessWidget {
  const AchievementsGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.bg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Achievements',
          style: GoogleFonts.inter(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'COURSE PROGRESS',
              style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Full-Stack Mastery', style: GoogleFonts.inter(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                Text('12/50', style: GoogleFonts.inter(color: AppColors.primary, fontSize: 20, fontWeight: FontWeight.w800)),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: const LinearProgressIndicator(
                value: 12 / 50,
                backgroundColor: AppColors.card,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                minHeight: 8,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('LEVEL 04', style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.bold)),
                Text('NEXT REWARD: SYSTEM ARCHITECT', style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 40),
            _buildSectionHeader(Icons.check_circle_outline, 'Unlocked Badges'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildBadgeItem('Logic Pro', Icons.terminal, true),
                _buildBadgeItem('Data Scout', Icons.search, true),
                _buildBadgeItem('Secure Dev', Icons.shield_outlined, true),
              ],
            ),
            const SizedBox(height: 40),
            _buildSectionHeader(Icons.lock_outline, 'Locked Badges'),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              mainAxisSpacing: 20,
              crossAxisSpacing: 10,
              childAspectRatio: 0.8,
              children: [
                _buildBadgeItem('ARCHITECT', Icons.architecture, false),
                _buildBadgeItem('KERNEL MASTER', Icons.memory, false),
                _buildBadgeItem('AI ENGINEER', Icons.psychology, false),
                _buildBadgeItem('CLOUD GURU', Icons.cloud_done, false),
                _buildBadgeItem('COMPILER EXPERT', Icons.settings_ethernet, false),
                _buildBadgeItem('NEURAL DEV', Icons.hub_outlined, false),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 18),
        const SizedBox(width: 8),
        Text(
          title,
          style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildBadgeItem(String label, IconData icon, bool isUnlocked) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: isUnlocked ? AppColors.primary.withOpacity(0.15) : AppColors.card,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isUnlocked ? AppColors.primary : AppColors.cardBorder,
              width: 1.5,
            ),
          ),
          child: Icon(
            isUnlocked ? icon : Icons.lock_outline,
            color: isUnlocked ? AppColors.primary : AppColors.textMuted,
            size: 32,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            color: isUnlocked ? Colors.white : AppColors.textMuted,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}