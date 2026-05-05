import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/admin_sidebar.dart';

class SystemHealthScreen extends StatelessWidget {
  const SystemHealthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Row(
        children: [
          const AdminSidebar(activeRoute: 'system'),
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
                        // 1. Hệ thống Uptime và Thông báo tổng quát
                        _buildMainStatusHeader(),
                        const SizedBox(height: 24),

                        // 2. Chi tiết sức khỏe từng Service & Biểu đồ Latency
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 3, child: _buildServiceHealthGrid()),
                            const SizedBox(width: 20),
                            Expanded(flex: 2, child: _buildLatencyChartCard()),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // 3. Live System Logs (Terminal-style)
                        _buildLiveSystemLogs(),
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
          const Icon(Icons.monitor_heart_outlined, color: AppColors.primary, size: 22),
          const SizedBox(width: 12),
          Text('System Health',
              style: GoogleFonts.inter(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
          const Spacer(),
          _buildSystemClock(),
        ],
      ),
    );
  }

  Widget _buildMainStatusHeader() {
    return Row(
      children: [
        _buildStatCard('OVERALL SYSTEM UPTIME', '99.98%', '+0.02% vs prev month', AppColors.success),
        const SizedBox(width: 20),
        Expanded(
          flex: 2,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.success.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.success.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                const Icon(Icons.check_circle, color: AppColors.success, size: 32),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ALL SYSTEMS NOMINAL', style: GoogleFonts.inter(color: AppColors.success, fontWeight: FontWeight.bold, fontSize: 16)),
                    Text('Last 24 Hours • No major incidents detected (82%)', style: TextStyle(color: AppColors.success.withOpacity(0.8), fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildServiceHealthGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('SERVICE HEALTH', style: GoogleFonts.inter(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 2.2,
          children: [
            _buildServiceItem('Judge0 API', 'Lat: 120ms', true),
            _buildServiceItem('Firebase Cloud Functions', 'Err: 0.04%', true),
            _buildServiceItem('PostgreSQL Database', 'Conn: 842 Active', true),
            _buildServiceItem('Redis Cache', 'Hit Ratio: 94.2%', true),
          ],
        ),
      ],
    );
  }

  Widget _buildLatencyChartCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('SYSTEM LATENCY (MS)', style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.bold)),
              Text('Average: 42ms', style: TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 20),
          // Giả lập biểu đồ đường sóng (Line chart)
          AspectRatio(
            aspectRatio: 1.5,
            child: CustomPaint(painter: _LatencyPainter()),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ['00:00', '08:00', '12:00', '16:00', '20:00'].map((t) => Text(t, style: TextStyle(color: AppColors.textMuted, fontSize: 10))).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveSystemLogs() {
    final List<Map<String, String>> logs = [
      {'time': '14:22:12', 'type': 'INFO', 'msg': 'User #882: Code session synced.'},
      {'time': '14:22:15', 'type': 'INFO', 'msg': 'Socket.io: 412 connected clients.'},
      {'time': '14:22:18', 'type': 'INFO', 'msg': 'Redis: cache-hit ratio 94.2%'},
      {'time': '14:22:20', 'type': 'INFO', 'msg': 'HTTP POST /api/v1/auth 201 Created'},
      {'time': '14:22:24', 'type': 'ERRO', 'msg': 'Database: Primary connection timeout (retrying...)'},
      {'time': '14:22:25', 'type': 'RECO', 'msg': 'Database: Connection re-established.'},
      {'time': '14:22:27', 'type': 'INFO', 'msg': 'Health check passed for all microservices.'},
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1117), // Terminal black
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.terminal, color: AppColors.textMuted, size: 16),
              const SizedBox(width: 8),
              Text('LIVE SYSTEM LOGS', style: GoogleFonts.sourceCodePro(color: AppColors.textMuted, fontSize: 11, fontWeight: FontWeight.bold)),
              const Spacer(),
              const Text('LIVE', style: TextStyle(color: AppColors.error, fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          ...logs.map((log) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.sourceCodePro(fontSize: 12, height: 1.4),
                children: [
                  TextSpan(text: '[${log['time']}] ', style: const TextStyle(color: AppColors.textMuted)),
                  TextSpan(
                    text: '${log['type']}: ',
                    style: TextStyle(color: log['type'] == 'ERRO' ? AppColors.error : (log['type'] == 'RECO' ? AppColors.success : AppColors.info)),
                  ),
                  TextSpan(text: log['msg']!, style: const TextStyle(color: Color(0xFFE1E4E8))),
                ],
              ),
            ),
          )).toList(),
        ],
      ),
    );
  }

  // --- Widget phụ trợ ---
  Widget _buildStatCard(String label, String value, String trend, Color trendColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.cardBorder)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(value, style: GoogleFonts.inter(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            Text(trend, style: TextStyle(color: trendColor, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceItem(String name, String meta, bool operational) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.bg, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.cardBorder)),
      child: Row(
        children: [
          Container(width: 8, height: 8, decoration: BoxDecoration(color: operational ? AppColors.success : AppColors.error, shape: BoxShape.circle)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(name, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                Text(meta, style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
              ],
            ),
          ),
          const Text('OPERATIONAL', style: TextStyle(color: AppColors.success, fontSize: 9, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSystemClock() {
    return Text('OS: Ubuntu 22.04 LTS • KERNEL: 5.15.0',
        style: GoogleFonts.sourceCodePro(color: AppColors.textMuted, fontSize: 10));
  }
}

// Painter vẽ đường sóng Latency giả lập
class _LatencyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.primary..style = PaintingStyle.stroke..strokeWidth = 2;
    final path = Path();
    path.moveTo(0, size.height * 0.8);
    path.quadraticBezierTo(size.width * 0.2, size.height * 0.4, size.width * 0.4, size.height * 0.6);
    path.quadraticBezierTo(size.width * 0.6, size.height * 0.1, size.width * 0.8, size.height * 0.7);
    path.lineTo(size.width, size.height * 0.2);
    canvas.drawPath(path, paint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}