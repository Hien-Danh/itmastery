import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';

class LearningWorkspaceScreen extends StatefulWidget {
  const LearningWorkspaceScreen({super.key});

  @override
  State<LearningWorkspaceScreen> createState() => _LearningWorkspaceScreenState();
}

class _LearningWorkspaceScreenState extends State<LearningWorkspaceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          // 1. Task Header
          _buildTaskHeader(),

          // 2. Main Workspace (Split View giả lập)
          Expanded(
            child: Container(
              color: const Color(0xFF0D1117), // Màu nền chuẩn VS Code
              child: Stack(
                children: [
                  _buildCodeEditor(),
                  _buildAIAssistantOverlay(),
                ],
              ),
            ),
          ),

          // 3. Action Bar
          _buildBottomActionBar(),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.card,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.close, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('3. Backpropagation', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold)),
          Text('Neural Networks Masterclass', style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
        ],
      ),
      actions: [
        IconButton(icon: const Icon(Icons.help_outline, size: 20), onPressed: () {}),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildTaskHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppColors.card,
        border: Border(bottom: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Row(
        children: [
          const Icon(Icons.lightbulb_outline, color: Colors.yellow, size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Complete the gradient descent function to minimize error.',
              style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeEditor() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: RichText(
        text: TextSpan(
          style: GoogleFonts.sourceCodePro(fontSize: 14, height: 1.6),
          children: const [
            TextSpan(text: 'def ', style: TextStyle(color: Color(0xFFC678DD))),
            TextSpan(text: 'calculate_gradient', style: TextStyle(color: Color(0xFF61AFEF))),
            TextSpan(text: '(weights, inputs, targets):\n'),
            TextSpan(text: '    # Your code here\n', style: TextStyle(color: AppColors.textMuted)),
            TextSpan(text: '    error = targets - (weights * inputs)\n'),
            TextSpan(text: '    gradient = ', style: TextStyle(color: Colors.white)),
            TextSpan(text: '____', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
          ],
        ),
      ),
    );
  }

  Widget _buildAIAssistantOverlay() {
    return Positioned(
      right: 16,
      bottom: 16,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 10)],
        ),
        child: const Row(
          children: [
            Icon(Icons.auto_awesome, color: Colors.white, size: 16),
            SizedBox(width: 8),
            Text('Ask Mentor', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomActionBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Row(
        children: [
          _toolBtn(Icons.terminal, 'Output'),
          const SizedBox(width: 12),
          _toolBtn(Icons.bug_report_outlined, 'Debug'),
          const Spacer(),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.success),
            child: const Text('Run Tests', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _toolBtn(IconData icon, String label) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, color: AppColors.textMuted, size: 20),
      Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 10)),
    ],
  );
}