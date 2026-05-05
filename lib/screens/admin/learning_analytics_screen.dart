import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/admin_sidebar.dart';

class LearningAnalyticsScreen extends StatelessWidget {
  const LearningAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Row(
        children: [
          // Sidebar cố định bên trái (active mục Analytics)
          const AdminSidebar(activeRoute: '/admin-analytics'),

          // Nội dung chính bên phải
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 32),

                  // Hàng thẻ chỉ số nhanh (Quick Stats)
                  Row(
                    children: [
                      _buildStatCard('Total Learners', '1,254', Icons.people, Colors.blue),
                      const SizedBox(width: 20),
                      _buildStatCard('Course Completion', '78%', Icons.verified, Colors.green),
                      const SizedBox(width: 20),
                      _buildStatCard('Avg. Study Time', '42m', Icons.timer, Colors.orange),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Biểu đồ tăng trưởng (Giả lập bằng Widget)
                  _buildSectionTitle('Growth Overview'),
                  const SizedBox(height: 16),
                  _buildGrowthChart(),

                  const SizedBox(height: 32),

                  // Bảng xếp hạng khóa học hot
                  _buildSectionTitle('Top Performing Courses'),
                  const SizedBox(height: 16),
                  _buildCourseRankingTable(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Learning Analytics', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
        Text('Track educational impact and user engagement', style: TextStyle(color: AppColors.textSecondary)),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: AppColors.textMuted, fontSize: 12, fontWeight: FontWeight.bold)),
                Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildGrowthChart() {
    return Container(
      height: 300,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Monthly Active Users', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              Icon(Icons.more_horiz, color: AppColors.textMuted),
            ],
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _buildBar(40, 'Jan'), _buildBar(60, 'Feb'), _buildBar(45, 'Mar'),
              _buildBar(90, 'Apr', isHighlight: true), _buildBar(70, 'May'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBar(double heightFactor, String label, {bool isHighlight = false}) {
    return Column(
      children: [
        Container(
          width: 40,
          height: heightFactor * 1.5,
          decoration: BoxDecoration(
            color: isHighlight ? AppColors.primary : AppColors.primary.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        const SizedBox(height: 12),
        Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
      ],
    );
  }

  Widget _buildCourseRankingTable() {
    return Container(
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          _buildTableRow('Python for Data Science', '452 Users', '9.2 Rating'),
          const Divider(color: AppColors.cardBorder, height: 1),
          _buildTableRow('Ethical Hacking 101', '380 Users', '8.9 Rating'),
          const Divider(color: AppColors.cardBorder, height: 1),
          _buildTableRow('Flutter Architecture', '210 Users', '9.5 Rating'),
        ],
      ),
    );
  }

  Widget _buildTableRow(String name, String users, String rating) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          const Icon(Icons.circle, size: 8, color: AppColors.primary),
          const SizedBox(width: 16),
          Expanded(child: Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
          Text(users, style: const TextStyle(color: AppColors.textSecondary)),
          const SizedBox(width: 40),
          Text(rating, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold));
  }
}