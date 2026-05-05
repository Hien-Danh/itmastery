import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/admin_sidebar.dart';

class NotificationCenterScreen extends StatefulWidget {
  const NotificationCenterScreen({super.key});

  @override
  State<NotificationCenterScreen> createState() => _NotificationCenterScreenState();
}

class _NotificationCenterScreenState extends State<NotificationCenterScreen> {
  final _titleCtrl = TextEditingController(text: 'Mastering Advanced Django Hooks');
  final _bodyCtrl = TextEditingController(text: 'Hey there! We just released a new module...');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Row(
        children: [
          const AdminSidebar(activeRoute: 'notifications'),
          Expanded(
            child: Column(
              children: [
                _buildTopBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Cột trái: Soạn thảo thông báo
                        Expanded(flex: 3, child: _buildComposerSection()),
                        const SizedBox(width: 24),
                        // Cột phải: Xem trước & Lịch sử
                        Expanded(flex: 2, child: _buildPreviewAndHistory()),
                      ],
                    ),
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
          Text('Notification Center',
              style: GoogleFonts.inter(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
          const Spacer(),
          ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Create New Notification'),
          ),
        ],
      ),
    );
  }

  Widget _buildComposerSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFieldLabel('NOTIFICATION TITLE'),
              const SizedBox(height: 8),
              _buildTextField(_titleCtrl, 'Enter title...'),
              const SizedBox(height: 20),
              _buildFieldLabel('MESSAGE BODY'),
              const SizedBox(height: 8),
              _buildTextField(_bodyCtrl, 'Enter message...', maxLines: 4),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: _buildInputColumn('TARGET AUDIENCE', 'Active Users')),
                  const SizedBox(width: 16),
                  Expanded(child: _buildInputColumn('SCHEDULED', 'Tomorrow, 09:00')),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  OutlinedButton(onPressed: () {}, child: const Text('Save Draft')),
                  const SizedBox(width: 12),
                  ElevatedButton(onPressed: () {}, child: const Text('Send Now')),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _buildHistoryList(),
      ],
    );
  }

  Widget _buildPreviewAndHistory() {
    return Column(
      children: [
        // Mobile Preview
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            children: [
              Text('MOBILE PREVIEW', style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              // Giả lập giao diện điện thoại
              Container(
                width: 220,
                height: 400,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.grey[800]!, width: 4),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 40, left: 10, right: 10,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), borderRadius: BorderRadius.circular(12)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(children: [
                              const Icon(Icons.school, color: AppColors.primary, size: 12),
                              const SizedBox(width: 4),
                              const Text('IT MASTERY • NOW', style: TextStyle(color: Colors.black, fontSize: 8, fontWeight: FontWeight.bold)),
                            ]),
                            const SizedBox(height: 4),
                            Text(_titleCtrl.text, style: const TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 2),
                            Text(_bodyCtrl.text, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.black, fontSize: 8)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryList() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('All Notifications', style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _buildNotificationRow('Python 3.10 Course Update Available', '2h ago', '42.8%'),
          _buildNotificationRow('7-Day Streak Reminder: Don\'t miss out!', 'Scheduled', '—'),
          _buildNotificationRow('Server Maintenance Window Notice', 'Sep 12, 14:20', '89.2%'),
        ],
      ),
    );
  }

  // --- Widget phụ trợ ---
  Widget _buildFieldLabel(String label) => Text(label,
      style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2));

  Widget _buildTextField(TextEditingController ctrl, String hint, {int maxLines = 1}) => TextField(
    controller: ctrl,
    maxLines: maxLines,
    onChanged: (_) => setState(() {}),
    style: const TextStyle(color: Colors.white, fontSize: 14),
    decoration: InputDecoration(fillColor: AppColors.bg, hintText: hint),
  );

  Widget _buildInputColumn(String label, String value) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _buildFieldLabel(label),
      const SizedBox(height: 8),
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: AppColors.bg, borderRadius: BorderRadius.circular(8)),
        child: Row(children: [Text(value, style: const TextStyle(fontSize: 12)), const Spacer(), const Icon(Icons.keyboard_arrow_down, size: 16)]),
      ),
    ],
  );

  Widget _buildNotificationRow(String title, String time, String openRate) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.white, fontSize: 13)),
              Text(time, style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
            ],
          )),
          Column(
            children: [
              Text(openRate, style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.bold)),
              const Text('OPEN RATE', style: TextStyle(color: AppColors.textMuted, fontSize: 8)),
            ],
          ),
        ],
      ),
    );
  }
}