import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';

class DiscussionDetailScreen extends StatelessWidget {
  const DiscussionDetailScreen({super.key});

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
        title: Text('Discussion', style: GoogleFonts.inter(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined, color: Colors.white, size: 20),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildUserHeader('User_404', '2h ago', ['#Python', '#Logic']),
                const SizedBox(height: 16),
                Text(
                  'How to optimize Python loops?',
                  style: GoogleFonts.inter(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                Text(
                  'I am working on a data processing script and the for-loops are quite slow. Is there a more efficient way using list comprehensions or vectorized operations?',
                  style: GoogleFonts.inter(color: AppColors.textSecondary, height: 1.5),
                ),
                const SizedBox(height: 16),
                _buildCodeSnippet(
                  'import numpy as np\ndata = np.random.rand(1000000)',
                ),
                const SizedBox(height: 32),
                Text('ANSWERS (12)', style: GoogleFonts.inter(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1)),
                const SizedBox(height: 16),
                _buildAiMentorAnswer(),
                const SizedBox(height: 24),
                _buildCommunityAnswer('CodeMaster', '1h ago', 'List comprehensions are definitely the first step if you aren\'t doing complex math. For large datasets, vectorization is the way to go.', '8'),
                _buildCommunityAnswer('Dev_Sarah', '45m ago', 'Check out the \'map\' function as well, it can sometimes be more performant than a standard for-loop in certain versions of Python.', '3'),
              ],
            ),
          ),
          _buildReplyInput(),
        ],
      ),
    );
  }

  Widget _buildUserHeader(String name, String time, List<String> tags) {
    return Row(
      children: [
        CircleAvatar(radius: 18, backgroundColor: AppColors.primary.withOpacity(0.2), child: Text(name[0], style: const TextStyle(color: AppColors.primary))),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: GoogleFonts.inter(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 14)),
            Text(time, style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 12)),
          ],
        ),
        const Spacer(),
        ...tags.map((tag) => Container(
          margin: const EdgeInsets.only(left: 8),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(6)),
          child: Text(tag, style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 11)),
        )),
      ],
    );
  }

  Widget _buildCodeSnippet(String code) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF0D1117), borderRadius: BorderRadius.circular(12)),
      child: Text(code, style: GoogleFonts.sourceCodePro(color: const Color(0xFFE1E4E8), fontSize: 13)),
    );
  }

  Widget _buildAiMentorAnswer() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: AppColors.primary, size: 18),
              const SizedBox(width: 8),
              Text('AI MENTOR FEATURED', style: GoogleFonts.inter(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 0.5)),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '"You should consider using NumPy for vectorization. It can be 100x faster than standard Python loops because it performs operations in compiled C-level code..."',
            style: GoogleFonts.inter(color: Colors.white, fontSize: 15, height: 1.6, fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.thumb_up_off_alt, color: AppColors.primary, size: 16),
              const SizedBox(width: 6),
              const Text('42', style: TextStyle(color: AppColors.primary)),
              const SizedBox(width: 20),
              const Text('Reply', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildCommunityAnswer(String name, String time, String content, String likes) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(name, style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(width: 8),
              Text(time, style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 8),
          Text(content, style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 14, height: 1.5)),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.thumb_up_off_alt, color: AppColors.textMuted, size: 16),
              const SizedBox(width: 6),
              Text(likes, style: const TextStyle(color: AppColors.textMuted)),
              const SizedBox(width: 20),
              const Text('Reply', style: TextStyle(color: AppColors.textMuted, fontSize: 13)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildReplyInput() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(24)),
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Write a reply...',
                  hintStyle: const TextStyle(color: AppColors.textMuted),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          const CircleAvatar(backgroundColor: AppColors.primary, child: Icon(Icons.send, color: Colors.white, size: 18)),
        ],
      ),
    );
  }
}