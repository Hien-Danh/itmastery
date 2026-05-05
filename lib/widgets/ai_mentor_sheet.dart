import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class AiMentorSheet extends StatelessWidget {
  const AiMentorSheet({super.key});

  // Hàm tĩnh để hiển thị BottomSheet từ bất kỳ đâu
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
        child: Column(
          children: [
            // Thanh cầm (Handle) để kéo sheet
            const SizedBox(height: 10),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                  color: AppColors.cardBorder,
                  borderRadius: BorderRadius.circular(2)),
            ),

            // Header của AI Mentor
            _buildHeader(context),

            // Ngữ cảnh hiện tại (Context Pill)[cite: 5, 12]
            _buildContextPill('NEURAL NETWORK LAYERS EXPLANATION'),

            const SizedBox(height: 12),

            // Danh sách tin nhắn chat
            Expanded(
              child: ListView(
                controller: controller,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  // Tin nhắn từ AI[cite: 5, 12]
                  _buildAiMessage(
                    'In a Dense layer, each neuron receives input from all neurons of the previous layer. Here is how you define a basic hidden layer in Python using Keras:',
                    codeSnippet: "from tensorflow.keras import layers\n\nmodel.add(layers.Dense(64, activation='relu'))",
                  ),

                  const SizedBox(height: 16),

                  // Tin nhắn từ người dùng[cite: 5, 12]
                  _buildUserMessage("Can you explain why we use the 'ReLU' activation function specifically?"),

                  const SizedBox(height: 16),

                  // Các hành động gợi ý nhanh (Quick Actions)
                  Wrap(
                    spacing: 8,
                    children: const [
                      _QuickAction(label: 'Explain simpler'),
                      _QuickAction(label: 'Show example'),
                    ],
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),

            // Thanh nhập liệu (Input bar) cố định ở dưới[cite: 5, 12]
            _buildInputBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.smart_toy_outlined, color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 12),
          Text('AI Mentor Assistant',
              style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700)),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.close, color: AppColors.textSecondary),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildContextPill(String contextText) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            const Icon(Icons.info_outline, color: AppColors.textSecondary, size: 16),
            const SizedBox(width: 8),
            Text('CONTEXT: $contextText',
                style: GoogleFonts.inter(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildAiMessage(String text, {String? codeSnippet}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(text,
              style: GoogleFonts.inter(color: Colors.white, fontSize: 14, height: 1.5)),
          if (codeSnippet != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF0D1117), // Màu nền code tối[cite: 5]
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(codeSnippet,
                  style: GoogleFonts.sourceCodePro(color: const Color(0xFFB392F0), fontSize: 13)),
            ),
          ],
          const SizedBox(height: 8),
          Text('AI Mentor • Just now',
              style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildUserMessage(String text) {
    return Align(
      alignment: Alignment.centerRight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            constraints: const BoxConstraints(maxWidth: 280),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(text,
                style: GoogleFonts.inter(color: Colors.white, fontSize: 14, height: 1.4)),
          ),
          const SizedBox(height: 4),
          Text('You • 1m ago',
              style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              style: const TextStyle(color: Colors.white),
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
            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            child: const Icon(Icons.arrow_upward, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final String label;
  const _QuickAction({required this.label});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(right: 8),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: AppColors.cardBorder),
    ),
    child: Text(label,
        style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 13)),
  );
}