import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';

class OnboardingCommitmentScreen extends StatefulWidget {
  const OnboardingCommitmentScreen({super.key});

  @override
  State<OnboardingCommitmentScreen> createState() => _OnboardingCommitmentScreenState();
}

class _OnboardingCommitmentScreenState extends State<OnboardingCommitmentScreen> {
  String _selectedLevel = 'Steady';

  final List<Map<String, String>> _options = [
    {'title': 'Casual', 'time': '5 mins/day'},
    {'title': 'Steady', 'time': '15 mins/day'},
    {'title': 'Insane', 'time': '30 mins/day'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          // Thêm vật lý cuộn để trải nghiệm mượt hơn trên mobile
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Step 3 of 3
                Text(
                  'STEP 3 OF 3',
                  style: GoogleFonts.inter(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'How much time can\nyou commit?',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 40),

                // Danh sách tùy chọn cam kết thời gian
                ..._options.map((opt) => _buildCommitmentCard(opt['title']!, opt['time']!)),

                // THAY THẾ Spacer() bằng SizedBox để tránh lỗi Overflow gạch vàng đen
                const SizedBox(height: 32),

                Center(
                  child: Text(
                    'Most students choose Steady to stay\non track!',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Card tóm tắt lộ trình học tập
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.auto_awesome_outlined, color: AppColors.primary, size: 20),
                      const SizedBox(width: 12),
                      Expanded( // Dùng Expanded cho phần text để tránh tràn ngang
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                                'YOUR LEARNING PATH',
                                style: GoogleFonts.inter(
                                    color: AppColors.textMuted,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1
                                )
                            ),
                            Text(
                              'University Student • Programming Hero',
                              style: GoogleFonts.inter(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Nút hoàn tất chuyển sang Success Screen
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      // Sử dụng Named Route để chuyển sang màn hình thành công
                      Navigator.pushNamed(context, '/success');
                    },
                    child: const Text('Start Learning'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCommitmentCard(String title, String time) {
    bool isSelected = _selectedLevel == title;
    return GestureDetector(
      onTap: () => setState(() => _selectedLevel = title),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.cardBorder,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              time,
              style: GoogleFonts.inter(
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}