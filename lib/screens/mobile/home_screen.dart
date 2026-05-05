import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/fixed_navbar.dart'; // Sử dụng Widget dùng chung

class MobileHomeScreen extends StatefulWidget {
  const MobileHomeScreen({super.key});

  @override
  State<MobileHomeScreen> createState() => _MobileHomeScreenState();
}

class _MobileHomeScreenState extends State<MobileHomeScreen> {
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
              // 1. Welcome Header - Chào Alex (hình image_a928d8.png)
              _buildHeader(),
              const SizedBox(height: 24),

              // 2. Search Bar
              _buildSearchBar(),
              const SizedBox(height: 32),

              // 3. Continue Learning Section
              _buildSectionHeader('Continue Learning', () {
                Navigator.pushNamed(context, '/library');
              }),
              const SizedBox(height: 16),
              _buildContinueCard(),
              const SizedBox(height: 32),

              // 4. Recommended Section
              _buildSectionHeader('Recommended', () {
                Navigator.pushNamed(context, '/library');
              }),
              const SizedBox(height: 16),
              _buildSpecialCard(),

              const SizedBox(height: 100), // Khoảng trống tránh bị Navbar che
            ],
          ),
        ),
      ),
      // Sử dụng FixedNavbar dùng chung để đồng bộ màu sắc và icon
      bottomNavigationBar: const FixedNavbar(activeRoute: '/home'),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hello, Alex!',
                style: GoogleFonts.inter(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
            Text('Ready to master the future?',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
          ],
        ),
        // Profile Avatar (AR - Alex)
        const CircleAvatar(
          radius: 20,
          backgroundColor: AppColors.primary,
          child: Text('AR', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: const Row(
        children: [
          Icon(Icons.search, color: AppColors.textMuted, size: 20),
          SizedBox(width: 12),
          Text('Search lessons, tracks...', style: TextStyle(color: AppColors.textMuted, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildContinueCard() {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/course-detail'),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.primary.withOpacity(0.8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('PYTHON LOGIC & FUNCTIONS',
                style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
            const SizedBox(height: 8),
            const Text('Advanced Loops & Data',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              children: [
                const Expanded(
                    child: LinearProgressIndicator(
                      value: 0.65,
                      backgroundColor: Colors.white24,
                      color: Colors.white,
                      minHeight: 6,
                    )
                ),
                const SizedBox(width: 12),
                Text('65%', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecialCard() {
    return Container(
      width: double.infinity,
      height: 160,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardBorder),
        image: const DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1550751827-4bd374c3f58b?q=80&w=600'),
          fit: BoxFit.cover,
          opacity: 0.3,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            const Text('SPECIALIZATION',
                style: TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.bold)),
            const Text('Ethical Hacking 101',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            Text('Master the art of defense',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback onTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: GoogleFonts.inter(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        TextButton(
            onPressed: onTap,
            child: const Text('View All', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold))
        ),
      ],
    );
  }
}