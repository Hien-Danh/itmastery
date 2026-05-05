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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('STEP 3 OF 3', style: GoogleFonts.inter(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.5)),[cite: 17]
              const SizedBox(height: 8),
              Text('How much time can\nyou commit?', style: GoogleFonts.inter(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800)),[cite: 17]
              const SizedBox(height: 32),
              _buildOption('Casual', '5 mins/day'),[cite: 17]
              _buildOption('Steady', '15 mins/day'),[cite: 17]
              _buildOption('Insane', '30 mins/day'),[cite: 17]
              const Spacer(),
              Center(
                  child: Text('Most students choose Steady to stay\non track!',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 13)),[cite: 17]
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                  onPressed: () {},
                  child: const Text('Start Learning'),[cite: 17]
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOption(String title, String time) {
    bool isSelected = _selectedLevel == title;
    return GestureDetector(
      onTap: () => setState(() => _selectedLevel = title),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? AppColors.primary : AppColors.cardBorder),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),[cite: 17]
            Text(time, style: GoogleFonts.inter(color: isSelected ? AppColors.primary : AppColors.textSecondary, fontWeight: FontWeight.bold)),[cite: 17]
          ],
        ),
      ),
    );
  }
}