import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/admin_sidebar.dart';

class CourseBuilderScreen extends StatefulWidget {
  final String courseName;
  const CourseBuilderScreen(
      {super.key, this.courseName = 'Neural Networks 101'});

  @override
  State<CourseBuilderScreen> createState() => _CourseBuilderScreenState();
}

class _CourseBuilderScreenState extends State<CourseBuilderScreen> {
  String _lessonTitle = 'What is a Neuron?';
  final _descCtrl = TextEditingController(
      text:
      'An introduction to biological and artificial neurons, exploring the fundamental building blocks of neural networks.');
  final _urlCtrl = TextEditingController(
      text: 'https://www.youtube.com/watch?v=aircAruvnKk');

  int _selectedLesson = 0;

  static const _modules = [
    {
      'title': 'Module 1: Foundations of AI',
      'status': 'DRAFT',
      'lessons': ['What is a Neuron?', 'Mathematical Principles.pdf', 'Setting up Jupyter Notebook'],
    },
    {
      'title': 'Module 2: Multilayer Perceptrons',
      'status': '',
      'lessons': <String>[],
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
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: const BoxDecoration(
                  border: Border(
                      bottom: BorderSide(color: AppColors.cardBorder))),
              child: Row(children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back,
                      color: AppColors.textSecondary, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
                Text('Course Builder: ',
                    style: GoogleFonts.inter(
                        color: AppColors.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600)),
                Text(widget.courseName,
                    style: GoogleFonts.inter(
                        color: AppColors.primary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600)),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: AppColors.success.withOpacity(0.3)),
                  ),
                  child: Row(children: [
                    const Icon(Icons.check_circle_outline,
                        color: AppColors.success, size: 14),
                    const SizedBox(width: 4),
                    Text('All changes saved',
                        style: GoogleFonts.inter(
                            color: AppColors.success, fontSize: 12)),
                  ]),
                ),
                const Spacer(),
                SizedBox(
                  width: 200,
                  height: 36,
                  child: TextField(
                    style: const TextStyle(
                        color: AppColors.textPrimary, fontSize: 13),
                    decoration: InputDecoration(
                      hintText: 'Search...',
                      prefixIcon: const Icon(Icons.search,
                          size: 16, color: AppColors.textSecondary),
                      contentPadding:
                      const EdgeInsets.symmetric(vertical: 8),
                      filled: true,
                      fillColor: AppColors.card,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: AppColors.cardBorder)),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                              color: AppColors.cardBorder)),
                    ),
                  ),
                ),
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
                              color: AppColors.error,
                              shape: BoxShape.circle))),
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
                      Text('System Admin',
                          style: GoogleFonts.inter(
                              color: AppColors.textSecondary, fontSize: 11)),
                    ]),
                const SizedBox(width: 12),
                const CircleAvatar(
                    radius: 18,
                    backgroundColor: AppColors.warning,
                    child: Text('A',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold))),
              ]),
            ),

            Expanded(
              child: Row(children: [
                // Left: Course content
                SizedBox(
                  width: 320,
                  child: Container(
                    decoration: const BoxDecoration(
                        border: Border(
                            right: BorderSide(color: AppColors.cardBorder))),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Row(children: [
                              Text('Course Content',
                                  style: GoogleFonts.inter(
                                      color: AppColors.textPrimary,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700)),
                              const Spacer(),
                              TextButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.add,
                                    size: 16, color: AppColors.primary),
                                label: Text('Add Module',
                                    style: GoogleFonts.inter(
                                        color: AppColors.primary,
                                        fontSize: 13)),
                                style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero),
                              ),
                            ]),
                          ),
                          Expanded(
                            child: ListView(children: [
                              ..._modules.map((mod) => _ModuleSection(
                                module: mod,
                                selectedLesson: _selectedLesson,
                                onSelectLesson: (i) =>
                                    setState(() => _selectedLesson = i),
                              )),
                            ]),
                          ),
                        ]),
                  ),
                ),

                // Right: Edit lesson panel
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Edit header
                          Row(children: [
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Edit Lesson:',
                                      style: GoogleFonts.inter(
                                          color: AppColors.textPrimary,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w700)),
                                  Text(_lessonTitle,
                                      style: GoogleFonts.inter(
                                          color: AppColors.textSecondary,
                                          fontSize: 14)),
                                ]),
                            const Spacer(),
                            OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                  side: const BorderSide(
                                      color: AppColors.cardBorder),
                                  foregroundColor: AppColors.textSecondary,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8))),
                              child: const Text('Discard'),
                            ),
                            const SizedBox(width: 10),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                  minimumSize: const Size(120, 44),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8))),
                              child: const Text('Save Changes'),
                            ),
                          ]),
                          const SizedBox(height: 24),

                          // Lesson title
                          _fieldLabel('LESSON TITLE'),
                          const SizedBox(height: 6),
                          TextField(
                            controller:
                            TextEditingController(text: _lessonTitle),
                            style: const TextStyle(color: AppColors.textPrimary),
                            onChanged: (v) => setState(() => _lessonTitle = v),
                            decoration: _inputDec(),
                          ),
                          const SizedBox(height: 16),

                          // Short description
                          _fieldLabel('SHORT DESCRIPTION'),
                          const SizedBox(height: 6),
                          TextField(
                            controller: _descCtrl,
                            style: const TextStyle(color: AppColors.textPrimary),
                            maxLines: 3,
                            decoration: _inputDec(),
                          ),
                          const SizedBox(height: 20),

                          // Resource upload + Preview thumbnail
                          Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        _fieldLabel('RESOURCE UPLOAD'),
                                        const SizedBox(height: 8),
                                        Container(
                                          height: 130,
                                          decoration: BoxDecoration(
                                            color: AppColors.card,
                                            borderRadius: BorderRadius.circular(10),
                                            border: Border.all(
                                                color: AppColors.cardBorder,
                                                style: BorderStyle.solid),
                                          ),
                                          child: Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                const Icon(Icons.cloud_upload_outlined,
                                                    color: AppColors.primary, size: 32),
                                                const SizedBox(height: 8),
                                                RichText(
                                                  text: TextSpan(
                                                      text:
                                                      'Drag and drop PDF or Video files\nhere, or ',
                                                      style: GoogleFonts.inter(
                                                          color: AppColors.textSecondary,
                                                          fontSize: 12),
                                                      children: [
                                                        TextSpan(
                                                            text: 'browse',
                                                            style: GoogleFonts.inter(
                                                                color: AppColors.primary,
                                                                fontSize: 12))
                                                      ]),
                                                  textAlign: TextAlign.center,
                                                ),
                                              ]),
                                        ),
                                      ]),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        _fieldLabel('PREVIEW THUMBNAIL'),
                                        const SizedBox(height: 8),
                                        Container(
                                          height: 130,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFE5E7EB),
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          child: const Center(
                                            child: Icon(Icons.image_outlined,
                                                color: Colors.grey, size: 40),
                                          ),
                                        ),
                                      ]),
                                ),
                              ]),
                          const SizedBox(height: 16),

                          // YouTube URL
                          _fieldLabel('YOUTUBE VIDEO URL'),
                          const SizedBox(height: 6),
                          Row(children: [
                            Expanded(
                              child: TextField(
                                controller: _urlCtrl,
                                style: const TextStyle(
                                    color: AppColors.primary, fontSize: 13),
                                decoration: InputDecoration(
                                  prefixIcon: const Icon(Icons.link,
                                      color: AppColors.textSecondary,
                                      size: 16),
                                  filled: true,
                                  fillColor: AppColors.card,
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                          color: AppColors.cardBorder)),
                                  enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                          color: AppColors.cardBorder)),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                  minimumSize: const Size(100, 50),
                                  side: const BorderSide(
                                      color: AppColors.cardBorder),
                                  foregroundColor: AppColors.textPrimary,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8))),
                              child: const Text('Verify Link'),
                            ),
                          ]),

                          const SizedBox(height: 32),
                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.rocket_launch_outlined,
                                  size: 18),
                              label: const Text('Publish Course'),
                            ),
                          ),
                        ]),
                  ),
                ),
              ]),
            ),
          ]),
        ),
      ]),
    );
  }

  InputDecoration _inputDec() => InputDecoration(
    filled: true,
    fillColor: AppColors.card,
    border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.cardBorder)),
    enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.cardBorder)),
    focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide:
        const BorderSide(color: AppColors.primary, width: 1.5)),
    contentPadding:
    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
  );

  Widget _fieldLabel(String text) => Text(text,
      style: GoogleFonts.inter(
          color: AppColors.textSecondary,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2));
}

class _ModuleSection extends StatelessWidget {
  final Map<String, dynamic> module;
  final int selectedLesson;
  final ValueChanged<int> onSelectLesson;

  const _ModuleSection(
      {required this.module,
        required this.selectedLesson,
        required this.onSelectLesson});

  @override
  Widget build(BuildContext context) {
    final lessons = module['lessons'] as List<String>;
    final hasDraft = module['status'] == 'DRAFT';

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      // Module header
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
            border: Border(
                bottom: BorderSide(color: AppColors.cardBorder, width: 0.5))),
        child: Row(children: [
          const Icon(Icons.drag_indicator,
              color: AppColors.textMuted, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(module['title'] as String,
                style: GoogleFonts.inter(
                    color: AppColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600)),
          ),
          if (hasDraft)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                  color: AppColors.warning.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(4)),
              child: Text('DRAFT',
                  style: GoogleFonts.inter(
                      color: AppColors.warning,
                      fontSize: 10,
                      fontWeight: FontWeight.w600)),
            ),
          if (!hasDraft)
            const Icon(Icons.keyboard_arrow_down,
                color: AppColors.textSecondary, size: 18),
        ]),
      ),

      // Lessons
      ...List.generate(lessons.length, (i) {
        final isActive = i == selectedLesson && hasDraft;
        IconData icon = Icons.play_circle_outline;
        if (lessons[i].endsWith('.pdf')) icon = Icons.description_outlined;
        if (lessons[i].contains('Jupyter') || lessons[i].contains('code')) {
          icon = Icons.code;
        }
        return GestureDetector(
          onTap: () => onSelectLesson(i),
          child: Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
            decoration: BoxDecoration(
              color: isActive
                  ? AppColors.primary.withOpacity(0.1)
                  : Colors.transparent,
              border: Border(
                  left: BorderSide(
                      color: isActive
                          ? AppColors.primary
                          : Colors.transparent,
                      width: 3),
                  bottom: BorderSide(
                      color: AppColors.cardBorder, width: 0.5)),
            ),
            child: Row(children: [
              const SizedBox(width: 20),
              const Icon(Icons.drag_indicator,
                  color: AppColors.textMuted, size: 14),
              const SizedBox(width: 8),
              Icon(icon,
                  color: isActive
                      ? AppColors.primary
                      : AppColors.textSecondary,
                  size: 16),
              const SizedBox(width: 8),
              Text(lessons[i],
                  style: GoogleFonts.inter(
                      color: isActive
                          ? AppColors.textPrimary
                          : AppColors.textSecondary,
                      fontSize: 13)),
            ]),
          ),
        );
      }),

      // Add lesson button (first module only)
      if (hasDraft)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: DottedBorderButton(
            label: '+ Add Lesson',
            onTap: () {},
          ),
        ),
    ]);
  }
}

class DottedBorderButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const DottedBorderButton(
      {super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Center(
        child: Text(label,
            style: GoogleFonts.inter(
                color: AppColors.textSecondary, fontSize: 13)),
      ),
    ),
  );
}