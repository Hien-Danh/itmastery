import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/admin_sidebar.dart';

class SupportTicketsScreen extends StatefulWidget {
  const SupportTicketsScreen({super.key});

  @override
  State<SupportTicketsScreen> createState() => _SupportTicketsScreenState();
}

class _SupportTicketsScreenState extends State<SupportTicketsScreen> {
  final _replyCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Row(
        children: [
          const AdminSidebar(activeRoute: 'tickets'),
          Expanded(
            child: Column(
              children: [
                _buildTopBar(),
                Expanded(
                  child: Row(
                    children: [
                      // Danh sách Ticket bên trái
                      Expanded(flex: 2, child: _buildTicketList()),
                      // Chi tiết Ticket & Chat bên phải
                      Expanded(flex: 3, child: _buildTicketDetail()),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Row(
        children: [
          Text('Support Tickets',
              style: GoogleFonts.inter(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
          const Spacer(),
          _buildFilterChip('Status: All'),
          const SizedBox(width: 12),
          _buildFilterChip('Priority: All'),
        ],
      ),
    );
  }

  Widget _buildTicketList() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(right: BorderSide(color: AppColors.cardBorder)),
      ),
      child: ListView(
        children: [
          _buildTicketTile('#TK-882', 'API Authentication Error', 'Sarah Jenkins', '24m ago', 'HIGH', true),
          _buildTicketTile('#TK-881', 'Billing Inquiry', 'Michael Chen', '2h ago', 'MEDIUM', false),
          _buildTicketTile('#TK-879', 'Lesson Video Not Loading', 'David Miller', '5h ago', 'LOW', false),
          _buildTicketTile('#TK-878', 'Course Content Missing', 'Elena Rodriguez', 'Yesterday', 'MEDIUM', false),
        ],
      ),
    );
  }

  Widget _buildTicketDetail() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Ticket
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('#TK-882: API Authentication Error', style: GoogleFonts.inter(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('Sarah Jenkins • Sarah.j@university.edu', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                ],
              ),
              _buildDevicePill('Chrome v114 / macOS'),
            ],
          ),
          const SizedBox(height: 24),

          // Chat Box giả lập
          Expanded(
            child: ListView(
              children: [
                _buildChatMessage('Sarah Jenkins', '10:15 AM', "Hi Support, I'm trying to authorize my API requests using the Bearer token provided in Module 4, but I keep getting a 401 Unauthorized error. I've double-checked the headers. Any ideas?", false),
                _buildChatMessage('Alex Rivers', '11:02 AM', "Hello Sarah! I'll look into this immediately. Can you confirm if you are including the \"Bearer\" prefix in the Authorization header before the token string?", true),
                _buildChatMessage('Sarah Jenkins', '11:15 AM', "Yes, I'm using 'Authorization: Bearer [TOKEN]'. I've tried refreshing the token but it still persists.", false),

                const SizedBox(height: 20),
                _buildInternalNote('Note: User recently upgraded their subscription. Check if the API scope was correctly updated in the Cognito pool.'),
              ],
            ),
          ),

          // Reply Input
          _buildReplyInput(),
        ],
      ),
    );
  }

  // --- Widget phụ trợ ---
  Widget _buildTicketTile(String id, String title, String user, String time, String priority, bool isSelected) {
    Color pColor = priority == 'HIGH' ? AppColors.error : (priority == 'MEDIUM' ? AppColors.warning : AppColors.info);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary.withOpacity(0.05) : Colors.transparent,
        border: Border(bottom: const BorderSide(color: AppColors.cardBorder, width: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(id, style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12)),
              Text(time, style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
            ],
          ),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(user, style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: pColor.withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
                child: Text(priority, style: TextStyle(color: pColor, fontSize: 9, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChatMessage(String author, String time, String text, bool isAdmin) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: isAdmin ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: isAdmin ? MainAxisAlignment.end : MainAxisAlignment.start,
            children: [
              Text(author, style: TextStyle(color: isAdmin ? AppColors.primary : Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
              const SizedBox(width: 8),
              Text(time, style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            constraints: const BoxConstraints(maxWidth: 400),
            decoration: BoxDecoration(
              color: isAdmin ? AppColors.primary.withOpacity(0.1) : AppColors.card,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isAdmin ? AppColors.primary.withOpacity(0.2) : AppColors.cardBorder),
            ),
            child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 13, height: 1.5)),
          ),
        ],
      ),
    );
  }

  Widget _buildInternalNote(String note) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.yellow.withOpacity(0.05), borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.yellow.withOpacity(0.2))),
      child: Row(
        children: [
          const Icon(Icons.lock_outline, color: Colors.yellow, size: 14),
          const SizedBox(width: 8),
          Expanded(child: Text('INTERNAL ADMIN NOTE: $note', style: const TextStyle(color: Colors.yellow, fontSize: 11, fontStyle: FontStyle.italic))),
        ],
      ),
    );
  }

  Widget _buildReplyInput() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.cardBorder)),
      child: Column(
        children: [
          TextField(
            controller: _replyCtrl,
            maxLines: 3,
            style: const TextStyle(color: Colors.white, fontSize: 14),
            decoration: const InputDecoration(hintText: 'Type your response...', border: InputBorder.none),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton(onPressed: () {}, child: const Text('Mark as Resolved')),
              const SizedBox(width: 12),
              ElevatedButton(onPressed: () {}, child: const Text('Send Response')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.cardBorder)),
    child: Row(children: [Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)), const SizedBox(width: 4), const Icon(Icons.arrow_drop_down, color: Colors.white, size: 16)]),
  );

  Widget _buildDevicePill(String text) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(color: AppColors.bg, borderRadius: BorderRadius.circular(6)),
    child: Text(text, style: TextStyle(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.bold)),
  );
}