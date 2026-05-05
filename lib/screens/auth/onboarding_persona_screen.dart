import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import 'goal_selection_screen.dart'; // Chuyển đến Step 2[cite: 33]

class OnboardingPersonaScreen extends StatefulWidget {
  const OnboardingPersonaScreen({super.key});

  @override
  State<OnboardingPersonaScreen> createState() => _OnboardingPersonaScreenState();
}

class _OnboardingPersonaScreenState extends State<OnboardingPersonaScreen> {
  // Mặc định chọn University Student để phù hợp với thông tin cá nhân của ông
  String _selectedPersona = 'University Student';

  final List<Map<String, String>> _personas = [
    {
      'title': 'K-12 Student',
      'desc': 'Focus on fun and logic',
      'icon': '🎮',
    },
    {
      'title': 'University Student',
      'desc': 'Focus on algorithms and career',
      'icon': '🎓',
    },
    {
      'title': 'Career Changer',
      'desc': 'Focus on efficiency and industry',
      'icon': '💼',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Chỉ số bước
              Text(
                'STEP 1 OF 3',
                style: GoogleFonts.inter(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 12),
              // Tiêu đề chính
              Text(
                'Tell us about yourself',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'This helps our AI mentor tailor your learning path',
                style: GoogleFonts.inter(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 40),

              // Danh sách các Persona[cite: 37]
              Expanded(
                child: ListView.builder(
                  itemCount: _personas.length,
                  itemBuilder: (context, index) {
                    final persona = _personas[index];
                    return _buildPersonaCard(
                      persona['title']!,
                      persona['desc']!,
                      persona['icon']!,
                    );
                  },
                ),
              ),

              // Nút tiếp tục[cite: 37]
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const GoalSelectionScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text('Next Step', style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward, size: 18),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPersonaCard(String title, String desc, String icon) {
    bool isSelected = _selectedPersona == title;
    return GestureDetector(
      onTap: () => setState(() => _selectedPersona = title),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.cardBorder,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            // Emoji hoặc Icon minh họa[cite: 37]
            Text(icon, style: const TextStyle(fontSize: 32)),
            const SizedBox(width: 20),
            // Nội dung text[cite: 37]
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    desc,
                    style: GoogleFonts.inter(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            // Radio indicator[cite: 37]
            Icon(
              isSelected ? Icons.check_circle : Icons.circle_outlined,
              color: isSelected ? AppColors.primary : AppColors.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}