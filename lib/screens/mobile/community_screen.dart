import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  int _selectedTab = 1; // Python selected
  int _navIndex = 2;    // Community active

  static const _tabs = ['General', 'Python', 'Neural Networks'];
  static const _posts = [
    {
      'user': 'User_404',
      'time': '2h ago',
      'tags': ['#Python', '#Logic'],
      'title': 'How to optimize Python loops?',
      'comments': 24,
      'likes': 156,
      'avatar': 'U',
    },
    {
      'user': 'Coder_X',
      'time': '5h ago',
      'tags': ['#AI', '#Hardware'],
      'title': 'Hardware for Deep Learning?',
      'comments': 12,
      'likes': 89,
      'avatar': 'C',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Row(children: [
              Text('Community',
                  style: GoogleFonts.inter(
                      color: AppColors.textPrimary,
                      fontSize: 28,
                      fontWeight: FontWeight.w800)),
              const Spacer(),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: const Icon(Icons.notifications_outlined,
                    color: AppColors.textSecondary, size: 20),
              ),
            ]),
          ),

          const SizedBox(height: 16),

          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: InputDecoration(
                hintText: 'Search discussions...',
                prefixIcon: const Icon(Icons.search,
                    color: AppColors.textSecondary, size: 18),
                filled: true,
                fillColor: AppColors.card,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                    const BorderSide(color: AppColors.cardBorder)),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                    const BorderSide(color: AppColors.cardBorder)),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Category tabs
          SizedBox(
            height: 38,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _tabs.length,
              itemBuilder: (_, i) {
                final active = i == _selectedTab;
                return GestureDetector(
                  onTap: () => setState(() => _selectedTab = i),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 8),
                    decoration: BoxDecoration(
                      color: active ? AppColors.primary : AppColors.card,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: active
                              ? AppColors.primary
                              : AppColors.cardBorder),
                    ),
                    child: Text(_tabs[i],
                        style: GoogleFonts.inter(
                            color: active
                                ? Colors.white
                                : AppColors.textSecondary,
                            fontSize: 13,
                            fontWeight: active
                                ? FontWeight.w600
                                : FontWeight.w400)),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // Posts
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                // Featured card
                _FeaturedCard(),
                const SizedBox(height: 12),
                // Regular posts
                ..._posts.map((p) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _PostCard(post: p),
                )),
              ],
            ),
          ),
        ]),
      ),

      // FAB
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),

      // Bottom nav
      bottomNavigationBar: _BottomNav(
          selected: _navIndex,
          onTap: (i) => setState(() => _navIndex = i)),
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    height: 170,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      gradient: const LinearGradient(
        colors: [Color(0xFF0D2137), Color(0xFF0A1628)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      border: Border.all(color: AppColors.cardBorder),
    ),
    child: Stack(children: [
      // Circuit pattern overlay
      Positioned.fill(
        child: CustomPaint(painter: _CircuitPainter()),
      ),
      Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.error,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text('HOT',
                    style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700)),
              ),
              const SizedBox(height: 8),
              Text('Master Neural Networks in 30 Days',
                  style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text('Join 2.4k others in the challenge',
                  style: GoogleFonts.inter(
                      color: AppColors.textSecondary, fontSize: 13)),
            ]),
      ),
    ]),
  );
}

class _CircuitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    // Simple circuit lines
    canvas.drawLine(
        const Offset(200, 20), const Offset(200, 80), paint);
    canvas.drawLine(
        const Offset(200, 80), const Offset(280, 80), paint);
    canvas.drawCircle(const Offset(280, 80), 4, paint);
    canvas.drawLine(
        const Offset(240, 40), const Offset(300, 40), paint);
    canvas.drawCircle(const Offset(300, 40), 4, paint);
  }

  @override
  bool shouldRepaint(_) => false;
}

class _PostCard extends StatelessWidget {
  final Map<String, dynamic> post;
  const _PostCard({required this.post});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: AppColors.cardBorder),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: AppColors.primary.withOpacity(0.2),
          child: Text(post['avatar'] as String,
              style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 10),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(post['user'] as String,
              style: GoogleFonts.inter(
                  color: AppColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600)),
          Text(post['time'] as String,
              style: GoogleFonts.inter(
                  color: AppColors.textMuted, fontSize: 11)),
        ]),
        const Spacer(),
        ...(post['tags'] as List<String>).map((tag) => Container(
          margin: const EdgeInsets.only(left: 6),
          padding:
          const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: AppColors.success.withOpacity(0.12),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(tag,
              style: GoogleFonts.inter(
                  color: AppColors.success, fontSize: 11)),
        )),
      ]),
      const SizedBox(height: 12),
      Text(post['title'] as String,
          style: GoogleFonts.inter(
              color: AppColors.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w600)),
      const SizedBox(height: 12),
      Row(children: [
        const Icon(Icons.chat_bubble_outline,
            color: AppColors.textSecondary, size: 16),
        const SizedBox(width: 4),
        Text('${post['comments']}',
            style: GoogleFonts.inter(
                color: AppColors.textSecondary, fontSize: 13)),
        const SizedBox(width: 16),
        const Icon(Icons.favorite_border,
            color: AppColors.textSecondary, size: 16),
        const SizedBox(width: 4),
        Text('${post['likes']}',
            style: GoogleFonts.inter(
                color: AppColors.textSecondary, fontSize: 13)),
      ]),
    ]),
  );
}

class _BottomNav extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onTap;
  const _BottomNav({required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(
      color: AppColors.surface,
      border: Border(top: BorderSide(color: AppColors.cardBorder)),
    ),
    child: SafeArea(
      top: false,
      child: Row(children: [
        _NavBtn(
            icon: Icons.home_outlined,
            label: 'HOME',
            active: selected == 0,
            onTap: () => onTap(0)),
        _NavBtn(
            icon: Icons.menu_book_outlined,
            label: 'LIBRARY',
            active: selected == 1,
            onTap: () => onTap(1)),
        _NavBtn(
            icon: Icons.people_outline,
            label: 'COMMUNITY',
            active: selected == 2,
            onTap: () => onTap(2),
            highlight: true),
        _NavBtn(
            icon: Icons.person_outline,
            label: 'PROFILE',
            active: selected == 3,
            onTap: () => onTap(3)),
      ]),
    ),
  );
}

class _NavBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final bool highlight;
  final VoidCallback onTap;
  const _NavBtn(
      {required this.icon,
        required this.label,
        required this.active,
        required this.onTap,
        this.highlight = false});

  @override
  Widget build(BuildContext context) => Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(children: [
          if (highlight && active)
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                  color: AppColors.primary, shape: BoxShape.circle),
              child: Icon(icon, color: Colors.white, size: 22),
            )
          else
            Icon(icon,
                color: active
                    ? AppColors.primary
                    : AppColors.textSecondary,
                size: 22),
          if (!(highlight && active)) ...[
            const SizedBox(height: 2),
            Text(label,
                style: GoogleFonts.inter(
                    color: active
                        ? AppColors.primary
                        : AppColors.textSecondary,
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5)),
          ],
        ]),
      ),
    ),
  );
}