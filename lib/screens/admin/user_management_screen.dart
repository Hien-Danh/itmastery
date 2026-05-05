import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/admin_sidebar.dart';

class UserManagementScreen extends StatelessWidget {
  const UserManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Row(
        children: [
          const AdminSidebar(activeRoute: 'users'),
          Expanded(
            child: Column(
              children: [
                _buildTopBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 1. Thống kê tổng quan
                        Row(
                          children: [
                            _buildStatCard('TOTAL USERS', '15,240', '+12.4%', true),
                            const SizedBox(width: 20),
                            _buildStatCard('ACTIVE TODAY', '3,892', '+5.2%', false),
                            const SizedBox(width: 20),
                            _buildSubscriptionSplitCard(),
                          ],
                        ),
                        const SizedBox(height: 32),

                        // 2. Thanh công cụ tìm kiếm và lọc
                        _buildToolBar(),
                        const SizedBox(height: 20),

                        // 3. Bảng quản lý người dùng
                        _buildUserTable(),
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
          Text('User Management',
              style: GoogleFonts.inter(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
          const Spacer(),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.file_download_outlined, size: 18),
            label: const Text('Export CSV'),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, String trend, bool isPositive) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                Text(value, style: GoogleFonts.inter(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(width: 8),
                Text(trend, style: TextStyle(color: isPositive ? AppColors.success : AppColors.error, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubscriptionSplitCard() {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SUBSCRIPTION SPLIT', style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                _splitIndicator(AppColors.textMuted, '6.8K', 'Free'),
                _splitIndicator(AppColors.primary, '6.1K', 'Pro'),
                _splitIndicator(AppColors.warning, '2.3K', 'Max'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _splitIndicator(Color color, String count, String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
            const SizedBox(width: 6),
            Text(count, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
          ]),
          Text(label, style: TextStyle(color: AppColors.textMuted, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildToolBar() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            style: const TextStyle(color: Colors.white, fontSize: 14),
            decoration: InputDecoration(
              hintText: 'Search by name, email or user ID...',
              prefixIcon: const Icon(Icons.search, color: AppColors.textMuted),
              fillColor: AppColors.card,
            ),
          ),
        ),
        const SizedBox(width: 16),
        _buildFilterBtn(Icons.filter_list, 'Filter'),
      ],
    );
  }

  Widget _buildUserTable() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          _buildTableHeader(),
          _buildUserRow('Lena Wu', 'ITM-7762', 'MAX', '32,800 XP', '102 Days', 'Dockerizing Python Apps'),
          _buildUserRow('Julianne Smith', 'ITM-8821', 'PRO', '12,450 XP', '14 Days', 'JavaScript Async Loops'),
          _buildUserRow('Marcus Thorne', 'ITM-6542', 'FREE', '8,920 XP', '5 Days', 'CSS Grid Mastery'),
          _buildUserRow('Karl Vance', 'ITM-9034', 'FREE', '4,120 XP', '0 Days', 'Basic HTML Structure'),
          _buildPagination(),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.cardBorder))),
      child: Row(
        children: [
          Expanded(flex: 3, child: _headerText('USER')),
          Expanded(flex: 2, child: _headerText('PLAN')),
          Expanded(flex: 2, child: _headerText('STATS')),
          Expanded(flex: 3, child: _headerText('ACTIVITY')),
          const SizedBox(width: 100, child: Text('ACTIONS', style: TextStyle(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }

  Widget _buildUserRow(String name, String id, String plan, String xp, String streak, String lastLesson) {
    Color planColor = plan == 'MAX' ? AppColors.warning : (plan == 'PRO' ? AppColors.primary : AppColors.textMuted);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.cardBorder, width: 0.5))),
      child: Row(
        children: [
          Expanded(flex: 3, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            Text('ID: $id', style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
          ])),
          Expanded(flex: 2, child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: planColor.withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
            child: Text(plan, style: TextStyle(color: planColor, fontSize: 10, fontWeight: FontWeight.bold)),
          )),
          Expanded(flex: 2, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(xp, style: const TextStyle(color: Colors.white, fontSize: 12)),
            Text('$streak Streak', style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
          ])),
          Expanded(flex: 3, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Last Lesson:', style: TextStyle(color: AppColors.textMuted, fontSize: 10)),
            Text(lastLesson, style: const TextStyle(color: Colors.white70, fontSize: 12, overflow: TextOverflow.ellipsis)),
          ])),
          SizedBox(width: 100, child: TextButton(onPressed: () {}, child: const Text('VIEW PROFILE', style: TextStyle(fontSize: 10)))),
        ],
      ),
    );
  }

  Widget _buildPagination() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Text('Showing 1 to 8 of 15,240 users', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
          const Spacer(),
          _pageBtn('Previous', false),
          _pageBtn('1', true),
          _pageBtn('2', false),
          _pageBtn('3', false),
          Text('...', style: TextStyle(color: AppColors.textMuted)),
          _pageBtn('1,905', false),
          _pageBtn('Next', false),
        ],
      ),
    );
  }

  // --- Widget phụ trợ ---
  Widget _headerText(String text) => Text(text, style: const TextStyle(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.bold));

  Widget _buildFilterBtn(IconData icon, String label) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(8), border: Border.all(color: AppColors.cardBorder)),
    child: Row(children: [Icon(icon, color: Colors.white, size: 16), const SizedBox(width: 8), Text(label, style: const TextStyle(color: Colors.white))]),
  );

  Widget _pageBtn(String label, bool active) => Padding(
    padding: const EdgeInsets.only(left: 8),
    child: TextButton(
      onPressed: () {},
      style: TextButton.styleFrom(backgroundColor: active ? AppColors.primary : Colors.transparent, minimumSize: const Size(32, 32)),
      child: Text(label, style: TextStyle(color: active ? Colors.white : AppColors.textMuted, fontSize: 12)),
    ),
  );
}