import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';

// ─────────────────────────────────────────────
// AI MENTOR BOTTOM SHEET
// ─────────────────────────────────────────────
class AiMentorSheet extends StatelessWidget {
  const AiMentorSheet({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AiMentorSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (_, controller) => Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          border: Border(top: BorderSide(color: AppColors.cardBorder)),
        ),
        child: Column(children: [
          // Handle
          const SizedBox(height: 10),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
                color: AppColors.cardBorder,
                borderRadius: BorderRadius.circular(2)),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.smart_toy_outlined,
                    color: AppColors.primary, size: 22),
              ),
              const SizedBox(width: 12),
              Text('AI Mentor Assistant',
                  style: GoogleFonts.inter(
                      color: AppColors.textPrimary,
                      fontSize: 17,
                      fontWeight: FontWeight.w700)),
              const Spacer(),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.close, color: AppColors.textSecondary),
              ),
            ]),
          ),

          // Context pill
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Row(children: [
                const Icon(Icons.info_outline,
                    color: AppColors.textSecondary, size: 16),
                const SizedBox(width: 8),
                Text('CONTEXT: NEURAL NETWORK LAYERS EXPLANATION',
                    style: GoogleFonts.inter(
                        color: AppColors.textSecondary,
                        fontSize: 11,
                        letterSpacing: 0.5)),
              ]),
            ),
          ),

          const SizedBox(height: 12),

          // Chat messages
          Expanded(
            child: ListView(
              controller: controller,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                // AI message
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            'In a Dense layer, each neuron receives input from all neurons of the previous layer. Here is how you define a basic hidden layer in Python using Keras:',
                            style: GoogleFonts.inter(
                                color: AppColors.textPrimary,
                                fontSize: 14,
                                height: 1.5)),
                        const SizedBox(height: 12),
                        // Code block
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0D1117),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: RichText(
                            text: TextSpan(
                                style: GoogleFonts.sourceCodePro(fontSize: 13),
                                children: const [
                                  TextSpan(
                                      text: 'from ',
                                      style: TextStyle(
                                          color: Color(0xFF79B8FF))),
                                  TextSpan(
                                      text: 'tensorflow.keras ',
                                      style: TextStyle(
                                          color: Color(0xFFB392F0))),
                                  TextSpan(
                                      text: 'import\n',
                                      style: TextStyle(
                                          color: Color(0xFF79B8FF))),
                                  TextSpan(
                                      text: 'layers\n\n',
                                      style: TextStyle(
                                          color: Color(0xFFB392F0))),
                                  TextSpan(
                                      text: 'model',
                                      style: TextStyle(
                                          color: Color(0xFFE1E4E8))),
                                  TextSpan(
                                      text: '.add(',
                                      style: TextStyle(
                                          color: Color(0xFFE1E4E8))),
                                  TextSpan(
                                      text: 'layers',
                                      style: TextStyle(
                                          color: Color(0xFFB392F0))),
                                  TextSpan(
                                      text: '.Dense(',
                                      style: TextStyle(
                                          color: Color(0xFFE1E4E8))),
                                  TextSpan(
                                      text: '64',
                                      style:
                                      TextStyle(color: Color(0xFF79B8FF))),
                                  TextSpan(
                                      text: ',\n    activation=',
                                      style: TextStyle(
                                          color: Color(0xFFE1E4E8))),
                                  TextSpan(
                                      text: "'relu'",
                                      style: TextStyle(
                                          color: Color(0xFF9ECBFF))),
                                  TextSpan(
                                      text: '))',
                                      style: TextStyle(
                                          color: Color(0xFFE1E4E8))),
                                ]),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text('AI Mentor • Just now',
                            style: GoogleFonts.inter(
                                color: AppColors.textMuted, fontSize: 11)),
                      ]),
                ),

                const SizedBox(height: 10),

                // User message
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 300),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                        "Can you explain why we use the 'ReLU' activation function specifically?",
                        style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 14,
                            height: 1.4)),
                  ),
                ),

                const SizedBox(height: 4),
                const Align(
                  alignment: Alignment.centerRight,
                  child: Text('You • 1m ago',
                      style: TextStyle(
                          color: AppColors.textMuted, fontSize: 11)),
                ),

                const SizedBox(height: 16),

                // Quick actions
                Wrap(spacing: 8, children: [
                  _QuickAction(label: 'Explain simpler'),
                  _QuickAction(label: 'Show example'),
                ]),
                const SizedBox(height: 80),
              ],
            ),
          ),

          // Input bar
          Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Row(children: [
              Expanded(
                child: TextField(
                  style: const TextStyle(color: AppColors.textPrimary),
                  decoration: const InputDecoration(
                    hintText: 'Ask your mentor...',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    filled: false,
                  ),
                ),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                    color: AppColors.primary, shape: BoxShape.circle),
                child: const Icon(Icons.arrow_upward,
                    color: Colors.white, size: 20),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final String label;
  const _QuickAction({required this.label});

  @override
  Widget build(BuildContext context) => Container(
    padding:
    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: AppColors.cardBorder),
    ),
    child: Text(label,
        style: GoogleFonts.inter(
            color: AppColors.textSecondary, fontSize: 13)),
  );
}

// ─────────────────────────────────────────────
// BADGE DETAILS SCREEN
// ─────────────────────────────────────────────
class BadgeDetailsScreen extends StatelessWidget {
  const BadgeDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(children: [
          // App bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Row(children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back,
                    color: AppColors.textPrimary, size: 22),
              ),
              const SizedBox(width: 12),
              Text('Achievements',
                  style: GoogleFonts.inter(
                      color: AppColors.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700)),
            ]),
          ),

          const SizedBox(height: 24),

          // Course progress
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('COURSE PROGRESS',
                      style: GoogleFonts.inter(
                          color: AppColors.textSecondary,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.2)),
                  const SizedBox(height: 8),
                  Row(children: [
                    Text('Full-Stack Mastery',
                        style: GoogleFonts.inter(
                            color: AppColors.textPrimary,
                            fontSize: 18,
                            fontWeight: FontWeight.w700)),
                    const Spacer(),
                    Text('12/50',
                        style: GoogleFonts.inter(
                            color: AppColors.primary,
                            fontSize: 22,
                            fontWeight: FontWeight.w800)),
                  ]),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: 12 / 50,
                    backgroundColor: AppColors.card,
                    valueColor:
                    const AlwaysStoppedAnimation(AppColors.primary),
                    minHeight: 6,
                    borderRadius: BorderRadius.circular(3),
                  ),
                  const SizedBox(height: 6),
                  Row(children: [
                    Text('LEVEL 04',
                        style: GoogleFonts.inter(
                            color: AppColors.textMuted,
                            fontSize: 10,
                            letterSpacing: 1.0)),
                    const Spacer(),
                    Text('NEXT REWARD: SYSTEM ARCHITECT',
                        style: GoogleFonts.inter(
                            color: AppColors.textMuted,
                            fontSize: 10,
                            letterSpacing: 1.0)),
                  ]),
                ]),
          ),

          const SizedBox(height: 24),

          // Unlocked badges
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(children: [
              const Icon(Icons.check_circle_outline,
                  color: AppColors.primary, size: 18),
              const SizedBox(width: 8),
              Text('Unlocked Badges',
                  style: GoogleFonts.inter(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w700)),
            ]),
          ),

          const SizedBox(height: 12),

          // Badge row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(children: [
              _BadgeTile(label: 'Logic Pro', active: true),
              const SizedBox(width: 10),
              _BadgeTile(label: 'Data Scout', active: false),
              const SizedBox(width: 10),
              _BadgeTile(label: 'Secure Dev', active: false),
            ]),
          ),

          // Badge detail overlay (bottom sheet style)
          const SizedBox(height: 20),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.bg,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(children: [
                // Handle
                const SizedBox(height: 10),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                      color: AppColors.cardBorder,
                      borderRadius: BorderRadius.circular(2)),
                ),
                const SizedBox(height: 20),

                // Badge icon
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.4),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.terminal,
                      color: Colors.white, size: 50),
                ),

                const SizedBox(height: 20),

                Text('Logic Pro',
                    style: GoogleFonts.inter(
                        color: AppColors.textPrimary,
                        fontSize: 28,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text('Earned on Oct 24, 2023',
                    style: GoogleFonts.inter(
                        color: AppColors.textSecondary, fontSize: 14)),

                const SizedBox(height: 20),

                // Achievement path
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            const Icon(Icons.check_circle_outline,
                                color: AppColors.primary, size: 16),
                            const SizedBox(width: 8),
                            Text('ACHIEVEMENT PATH',
                                style: GoogleFonts.inter(
                                    color: AppColors.textSecondary,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1.2)),
                          ]),
                          const SizedBox(height: 8),
                          Text(
                              'Completed 10 logic challenges with 100% accuracy.',
                              style: GoogleFonts.inter(
                                  color: AppColors.textPrimary,
                                  fontSize: 14,
                                  height: 1.5)),
                        ]),
                  ),
                ),

                const SizedBox(height: 16),

                // Reward
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(children: [
                    const Icon(Icons.star_outline,
                        color: AppColors.warning, size: 20),
                    const SizedBox(width: 8),
                    Text('Reward:  ',
                        style: GoogleFonts.inter(
                            color: AppColors.warning, fontSize: 14)),
                    Text('+500 XP',
                        style: GoogleFonts.inter(
                            color: AppColors.warning,
                            fontSize: 16,
                            fontWeight: FontWeight.w800)),
                  ]),
                ),

                const Spacer(),

                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
                  child: SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Text('Awesome!'),
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}

class _BadgeTile extends StatelessWidget {
  final String label;
  final bool active;
  const _BadgeTile({required this.label, required this.active});

  @override
  Widget build(BuildContext context) => Column(children: [
    Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: active
            ? AppColors.primary.withOpacity(0.15)
            : AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: active ? AppColors.primary : AppColors.cardBorder),
      ),
      child: Icon(Icons.terminal,
          color: active ? AppColors.primary : AppColors.textMuted,
          size: 28),
    ),
    const SizedBox(height: 6),
    Text(label,
        style: GoogleFonts.inter(
            color: active
                ? AppColors.textPrimary
                : AppColors.textSecondary,
            fontSize: 11)),
  ]);
}