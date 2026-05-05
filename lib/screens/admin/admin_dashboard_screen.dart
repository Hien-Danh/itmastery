import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import '../../theme/app_theme.dart';
import '../../widgets/admin_sidebar.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Row(
        children: [
          const AdminSidebar(activeRoute: '/admin-dashboard'),
          Expanded(
            child: Column(
              children: [
                _TopBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 3, child: _UserGrowthCard()),
                            const SizedBox(width: 16),
                            Expanded(flex: 2, child: _RevenueCard()),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 2, child: _ErrorHeatmapCard()),
                            const SizedBox(width: 16),
                            Expanded(child: _SystemStatusCard()),
                            const SizedBox(width: 16),
                            Expanded(flex: 2, child: _RecentTicketsCard()),
                          ],
                        ),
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
}

class _TopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.cardBorder))),
      child: Row(children: [
        Text('Dashboard Overview',
            style: GoogleFonts.inter(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w700)),
        const Spacer(),
        Icon(Icons.search, color: AppColors.textSecondary, size: 20),
        const SizedBox(width: 20),
        Column(mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Alex Rivers',
                  style: GoogleFonts.inter(
                      color: AppColors.textPrimary,
                      fontSize: 13,
                      fontWeight: FontWeight.w600)),
              Text('System Admin',
                  style: GoogleFonts.inter(
                      color: AppColors.textSecondary, fontSize: 11)),
            ]),
        const SizedBox(width: 12),
        const CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.primary,
            child: Text('A',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold))),
      ]),
    );
  }
}

class _UserGrowthCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text('USER GROWTH',
              style: GoogleFonts.inter(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2)),
          const Spacer(),
          _ToggleChip(label: 'Week', active: false),
          const SizedBox(width: 6),
          _ToggleChip(label: 'Month', active: true),
        ]),
        const SizedBox(height: 12),
        Text('12,450',
            style: GoogleFonts.inter(
                color: AppColors.textPrimary,
                fontSize: 36,
                fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        Row(children: [
          Text('+15.2%',
              style: GoogleFonts.inter(
                  color: AppColors.success,
                  fontSize: 13,
                  fontWeight: FontWeight.w600)),
          const SizedBox(width: 6),
          Text('vs last month',
              style: GoogleFonts.inter(
                  color: AppColors.textSecondary, fontSize: 12)),
        ]),
        const SizedBox(height: 20),
        SizedBox(height: 140, child: CustomPaint(painter: _ChartPainter())),
      ]),
    );
  }
}

class _ChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.primary.withOpacity(0.3),
          AppColors.primary.withOpacity(0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    // Smooth curve points
    final points = [
      Offset(0, size.height * 0.75),
      Offset(size.width * 0.15, size.height * 0.55),
      Offset(size.width * 0.3, size.height * 0.65),
      Offset(size.width * 0.45, size.height * 0.3),
      Offset(size.width * 0.6, size.height * 0.15),
      Offset(size.width * 0.75, size.height * 0.25),
      Offset(size.width * 0.85, size.height * 0.55),
      Offset(size.width, size.height * 0.45),
    ];

    final path = Path()..moveTo(points[0].dx, points[0].dy);
    for (int i = 0; i < points.length - 1; i++) {
      final cp1 = Offset((points[i].dx + points[i + 1].dx) / 2, points[i].dy);
      final cp2 =
      Offset((points[i].dx + points[i + 1].dx) / 2, points[i + 1].dy);
      path.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, points[i + 1].dx,
          points[i + 1].dy);
    }

    // Fill
    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_) => false;
}

class _RevenueCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text('REVENUE (ARR)',
              style: GoogleFonts.inter(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2)),
          const Spacer(),
          Icon(Icons.credit_card_outlined,
              color: AppColors.primary, size: 20),
        ]),
        const SizedBox(height: 12),
        Text('\$45,230.00',
            style: GoogleFonts.sourceCodePro(
                color: AppColors.textPrimary,
                fontSize: 28,
                fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        Text('+8.4% increase',
            style: GoogleFonts.inter(
                color: AppColors.success,
                fontSize: 13,
                fontWeight: FontWeight.w600)),
        const SizedBox(height: 20),
        _RevRow(label: 'Subscriptions', amount: '\$38,000', percent: 0.84),
        const SizedBox(height: 12),
        _RevRow(label: 'Enterprise Deals', amount: '\$7,230', percent: 0.16),
      ]),
    );
  }
}

class _RevRow extends StatelessWidget {
  final String label, amount;
  final double percent;
  const _RevRow(
      {required this.label, required this.amount, required this.percent});

  @override
  Widget build(BuildContext context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Text(label,
              style: GoogleFonts.inter(
                  color: AppColors.textSecondary, fontSize: 12)),
          const Spacer(),
          Text(amount,
              style: GoogleFonts.inter(
                  color: AppColors.textPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
        ]),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: percent,
          backgroundColor: AppColors.cardBorder,
          valueColor:
          const AlwaysStoppedAnimation<Color>(AppColors.primary),
          minHeight: 4,
          borderRadius: BorderRadius.circular(2),
        ),
      ]);
}

class _ErrorHeatmapCard extends StatelessWidget {
  static final _rnd = math.Random(42);
  static final _colors = [
    AppColors.error,
    AppColors.error.withOpacity(0.6),
    AppColors.card,
    AppColors.error.withOpacity(0.3),
  ];

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text('Error Heatmap Preview',
              style: GoogleFonts.inter(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20)),
            child: Text('Live feed',
                style: GoogleFonts.inter(
                    color: AppColors.error, fontSize: 11)),
          ),
        ]),
        const SizedBox(height: 16),
        // Heatmap grid
        Wrap(
          spacing: 4,
          runSpacing: 4,
          children: List.generate(16, (i) {
            final c = _colors[_rnd.nextInt(_colors.length)];
            return Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: c,
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        ),
        const SizedBox(height: 16),
        Text('TOP SYNTAX MISTAKES',
            style: GoogleFonts.inter(
                color: AppColors.textSecondary,
                fontSize: 10,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.2)),
        const SizedBox(height: 8),
        _MistakeRow(label: 'Missing Semicolon', percent: '24%'),
        const SizedBox(height: 6),
        _MistakeRow(label: 'Infinite Loops', percent: '18%'),
      ]),
    );
  }
}

class _MistakeRow extends StatelessWidget {
  final String label, percent;
  const _MistakeRow({required this.label, required this.percent});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    decoration: BoxDecoration(
      color: AppColors.bg,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(children: [
      Text(label,
          style: GoogleFonts.inter(
              color: AppColors.textPrimary, fontSize: 13)),
      const Spacer(),
      Text(percent,
          style: GoogleFonts.inter(
              color: AppColors.error,
              fontSize: 13,
              fontWeight: FontWeight.w600)),
    ]),
  );
}

class _SystemStatusCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('System Status',
            style: GoogleFonts.inter(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w600)),
        const SizedBox(height: 16),
        _StatusRow(label: 'Judge0\nAPI', status: 'Operational', ok: true),
        const Divider(color: AppColors.cardBorder, height: 20),
        _StatusRow(
            label: 'Cloud\nFunctions', status: 'Operational', ok: true),
        const Divider(color: AppColors.cardBorder, height: 20),
        _StatusRow(
            label: 'PostgreSQL\nPrimary',
            status: 'High\nLatency',
            ok: false),
        const SizedBox(height: 16),
        Text('LAST SYNC: 2M AGO',
            style: GoogleFonts.sourceCodePro(
                color: AppColors.textMuted,
                fontSize: 10,
                letterSpacing: 1.2)),
      ]),
    );
  }
}

class _StatusRow extends StatelessWidget {
  final String label, status;
  final bool ok;
  const _StatusRow(
      {required this.label, required this.status, required this.ok});

  @override
  Widget build(BuildContext context) => Row(children: [
    Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: ok ? AppColors.success : AppColors.error,
        shape: BoxShape.circle,
      ),
    ),
    const SizedBox(width: 10),
    Text(label,
        style: GoogleFonts.inter(
            color: AppColors.textPrimary, fontSize: 12)),
    const Spacer(),
    Text(status,
        textAlign: TextAlign.end,
        style: GoogleFonts.inter(
            color: ok ? AppColors.success : AppColors.warning,
            fontSize: 11,
            fontWeight: FontWeight.w600)),
  ]);
}

class _RecentTicketsCard extends StatelessWidget {
  static const _tickets = [
    {
      'id': '#TK-882',
      'time': '12m ago',
      'title': 'Compiler error on Python 3.10',
      'user': 'j_smith'
    },
    {
      'id': '#TK-881',
      'time': '45m ago',
      'title': 'Reset password not receiving email',
      'user': 'dev_karl'
    },
    {
      'id': '#TK-880',
      'time': '2h ago',
      'title': 'API Timeout in Enterprise module',
      'user': 'enterprise_admin'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text('Recent Tickets',
              style: GoogleFonts.inter(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600)),
          const Spacer(),
          Icon(Icons.more_horiz,
              color: AppColors.textSecondary, size: 20),
        ]),
        const SizedBox(height: 16),
        ...List.generate(_tickets.length, (i) {
          final t = _tickets[i];
          return Column(children: [
            if (i > 0) const Divider(color: AppColors.cardBorder, height: 20),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Text(t['id']!,
                      style: GoogleFonts.inter(
                          color: AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(width: 8),
                  Text(t['time']!,
                      style: GoogleFonts.inter(
                          color: AppColors.textSecondary,
                          fontSize: 11)),
                ]),
                const SizedBox(height: 4),
                SizedBox(
                  width: 220,
                  child: Text(t['title']!,
                      style: GoogleFonts.inter(
                          color: AppColors.textPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.w500)),
                ),
                const SizedBox(height: 2),
                Text('User: ${t['user']}',
                    style: GoogleFonts.inter(
                        color: AppColors.textSecondary,
                        fontSize: 11)),
              ]),
            ]),
          ]);
        }),
      ]),
    );
  }
}

// Reusable card wrapper
class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.cardBorder),
    ),
    child: child,
  );
}

class _ToggleChip extends StatelessWidget {
  final String label;
  final bool active;
  const _ToggleChip({required this.label, required this.active});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
    decoration: BoxDecoration(
      color: active ? AppColors.primary : AppColors.bg,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(label,
        style: GoogleFonts.inter(
            color: active ? Colors.white : AppColors.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w500)),
  );
}