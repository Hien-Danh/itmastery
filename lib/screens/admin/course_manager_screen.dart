import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/admin_sidebar.dart';
import 'course_builder_screen.dart';

class CourseManagerScreen extends StatelessWidget {
  const CourseManagerScreen({super.key});

  static const _courses = [
    {
      'title': 'Neural Networks 101',
      'desc': 'Foundational concepts of deep learning and architecture design for beginners.',
      'lessons': 24,
      'students': 1240,
      'status': 'ACTIVE',
      'icon': Icons.bolt,
      'iconColor': Color(0xFF8B5CF6),
    },
    {
      'title': 'Advanced DevOps Pipelines',
      'desc': 'Mastering CI/CD with Kubernetes, GitHub Actions, and Terraform automation.',
      'lessons': 12,
      'students': 0,
      'status': 'DRAFT',
      'icon': Icons.code,
      'iconColor': Color(0xFF2563EB),
    },
    {
      'title': 'Cybersecurity Essentials',
      'desc': 'Proactive defense strategies, penetration testing basics, and risk management.',
      'lessons': 38,
      'students': 2855,
      'status': 'ACTIVE',
      'icon': Icons.shield_outlined,
      'iconColor': Color(0xFFF59E0B),
    },
    {
      'title': 'UI/UX Design for Engineers',
      'desc': 'Bridging the gap between code and aesthetic functional design systems.',
      'lessons': 15,
      'students': 912,
      'status': 'ACTIVE',
      'icon': Icons.palette_outlined,
      'iconColor': Color(0xFFEC4899),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Row(children: [
        const AdminSidebar(activeRoute: 'courses'),
        Expanded(
          child: Column(children: [
            // Top bar
            Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              decoration: const BoxDecoration(
                  border: Border(
                      bottom: BorderSide(color: AppColors.cardBorder))),
              child: Row(children: [
                Text('Course Manager',
                    style: GoogleFonts.inter(
                        color: AppColors.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.w700)),
                const Spacer(),
                Icon(Icons.search,
                    color: AppColors.textSecondary, size: 20),
                const SizedBox(width: 16),
                Stack(children: [
                  const Icon(Icons.notifications_none_rounded,
                      color: AppColors.textSecondary),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                          color: AppColors.error, shape: BoxShape.circle),
                    ),
                  ),
                ]),
                const SizedBox(width: 16),
                Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('Alex Rivers',
                          style: GoogleFonts.inter(
                              color: AppColors.textPrimary,
                              fontSize: 13,
                              fontWeight: FontWeight.w600)),
                      Text('SYSTEM ADMIN',
                          style: GoogleFonts.inter(
                              color: AppColors.textSecondary,
                              fontSize: 10,
                              letterSpacing: 1.0)),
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
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Search + Add
                      Row(children: [
                        Expanded(
                          child: TextField(
                            style:
                            const TextStyle(color: AppColors.textPrimary),
                            decoration: InputDecoration(
                              hintText: 'Search courses, tags, or IDs...',
                              prefixIcon: const Icon(Icons.search,
                                  color: AppColors.textSecondary, size: 18),
                              filled: true,
                              fillColor: AppColors.card,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: AppColors.cardBorder),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: AppColors.cardBorder),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 14),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.add, size: 18),
                          label: const Text('Add New Course'),
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(0, 48),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 14),
                          ),
                        ),
                      ]),
                      const SizedBox(height: 24),

                      // Course grid
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 440,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 1.1,
                        ),
                        itemCount: _courses.length,
                        itemBuilder: (_, i) =>
                            _CourseCard(course: _courses[i], onEdit: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => CourseBuilderScreen(
                                          courseName: _courses[i]['title'] as String)));
                            }),
                      ),
                    ]),
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}

class _CourseCard extends StatelessWidget {
  final Map<String, dynamic> course;
  final VoidCallback onEdit;
  const _CourseCard({required this.course, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    final isActive = course['status'] == 'ACTIVE';
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: (course['iconColor'] as Color).withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(course['icon'] as IconData,
                color: course['iconColor'] as Color, size: 22),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isActive
                  ? AppColors.success.withOpacity(0.12)
                  : AppColors.warning.withOpacity(0.12),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: isActive
                    ? AppColors.success.withOpacity(0.3)
                    : AppColors.warning.withOpacity(0.3),
              ),
            ),
            child: Text(course['status'] as String,
                style: GoogleFonts.inter(
                    color: isActive ? AppColors.success : AppColors.warning,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8)),
          ),
        ]),
        const SizedBox(height: 14),
        Text(course['title'] as String,
            style: GoogleFonts.inter(
                color: AppColors.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Text(course['desc'] as String,
            style: GoogleFonts.inter(
                color: AppColors.textSecondary, fontSize: 12, height: 1.5),
            maxLines: 2,
            overflow: TextOverflow.ellipsis),
        const SizedBox(height: 16),
        Row(children: [
          _StatBox(label: 'LESSONS', value: course['lessons'].toString()),
          const SizedBox(width: 8),
          _StatBox(label: 'STUDENTS', value: _fmt(course['students'] as int)),
        ]),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(
            child: OutlinedButton(
              onPressed: onEdit,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.cardBorder),
                foregroundColor: AppColors.textPrimary,
                minimumSize: const Size(0, 36),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Edit', style: TextStyle(fontSize: 13)),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.cardBorder),
                foregroundColor: AppColors.textPrimary,
                minimumSize: const Size(0, 36),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Preview', style: TextStyle(fontSize: 13)),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.cardBorder),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.delete_outline,
                color: AppColors.error, size: 16),
          ),
        ]),
      ]),
    );
  }

  String _fmt(int n) => n >= 1000
      ? '${(n / 1000).toStringAsFixed(n % 1000 == 0 ? 0 : 1)}k'
      : n.toString();
}

class _StatBox extends StatelessWidget {
  final String label, value;
  const _StatBox({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: GoogleFonts.inter(
                color: AppColors.textSecondary,
                fontSize: 9,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.0)),
        const SizedBox(height: 2),
        Text(value,
            style: GoogleFonts.inter(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w700)),
      ]),
    ),
  );
}