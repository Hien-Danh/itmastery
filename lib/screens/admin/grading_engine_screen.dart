import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/admin_sidebar.dart';

class GradingEngineScreen extends StatefulWidget {
  const GradingEngineScreen({super.key});

  @override
  State<GradingEngineScreen> createState() => _GradingEngineScreenState();
}

class _GradingEngineScreenState extends State<GradingEngineScreen> {
  String _selectedLang = 'Python 3.10';
  final _timeLimitCtrl = TextEditingController(text: '2000');
  final _memoryLimitCtrl = TextEditingController(text: '512');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Row(
        children: [
          const AdminSidebar(activeRoute: 'courses'),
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
                        _buildHeader(),
                        const SizedBox(height: 24),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 2, child: _buildRuntimeConfig()),
                            const SizedBox(width: 20),
                            Expanded(flex: 3, child: _buildCodePreview()),
                          ],
                        ),
                        const SizedBox(height: 24),
                        _buildTestCaseManager(),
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
          Text('Grading Engine: Neural Networks 101',
              style: GoogleFonts.inter(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
          const Spacer(),
          const Icon(Icons.settings_outlined, color: AppColors.textSecondary, size: 20),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Runtime Config', style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
            Text('Configure how student code is executed and validated.',
                style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 13)),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.play_arrow_rounded, size: 18),
          label: const Text('Run Test'),
        ),
      ],
    );
  }

  Widget _buildRuntimeConfig() {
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
          _fieldLabel('PROGRAMMING LANGUAGE'),
          const SizedBox(height: 8),
          _buildDropdown(['Python 3.10', 'C++', 'Java 17']),
          const SizedBox(height: 20),
          _fieldLabel('TIME LIMIT (MS)'),
          const SizedBox(height: 8),
          _buildTextField(_timeLimitCtrl),
          const SizedBox(height: 20),
          _fieldLabel('MEMORY LIMIT (MB)'),
          const SizedBox(height: 8),
          _buildTextField(_memoryLimitCtrl),
        ],
      ),
    );
  }

  Widget _buildCodePreview() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1117),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('SAMPLE SOLUTION', style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(
            'import numpy as np\n\ndef forward_pass(X, weights, bias):\n    z = np.dot(X, weights) + bias\n    return 1/(1+ np.exp(-z))',
            style: GoogleFonts.sourceCodePro(color: const Color(0xFFE1E4E8), fontSize: 13, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildTestCaseManager() {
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
              Text('Test Case Manager', style: GoogleFonts.inter(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
              TextButton.icon(onPressed: () {}, icon: const Icon(Icons.add, size: 16), label: const Text('Add Test Case')),
            ],
          ),
          const SizedBox(height: 16),
          _buildTestCaseTable(),
        ],
      ),
    );
  }

  Widget _buildTestCaseTable() {
    return Table(
      columnWidths: const {
        0: FlexColumnWidth(2),
        1: FlexColumnWidth(2),
        2: IntrinsicColumnWidth(),
        3: IntrinsicColumnWidth(),
      },
      children: [
        _buildTableHeader(),
        _buildTableRow('[[0.5, 0.1], [0.3, 0.8]]', '[0.645, 0.721]', '25%'),
        _buildTableRow('[[1.0, 1.0], [0.0, 0.0]]', '[0.880, 0.500]', '25%'),
        _buildTableRow('[[-0.5, 0.5]]', '[0.500]', '50%'),
      ],
    );
  }

  TableRow _buildTableHeader() {
    return TableRow(
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.cardBorder))),
      children: ['INPUT', 'EXPECTED OUTPUT', 'WEIGHT (%)', 'ACTIONS'].map((h) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text(h, style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold)),
      )).toList(),
    );
  }

  TableRow _buildTableRow(String input, String output, String weight) {
    return TableRow(
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.cardBorder, width: 0.5))),
      children: [
        _tableCell(input, isCode: true),
        _tableCell(output, isCode: true),
        _tableCell(weight),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              TextButton(onPressed: () {}, child: const Text('Edit', style: TextStyle(fontSize: 12))),
              TextButton(onPressed: () {}, child: const Text('Delete', style: TextStyle(fontSize: 12, color: AppColors.error))),
            ],
          ),
        ),
      ],
    );
  }

  Widget _tableCell(String text, {bool isCode = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Text(text, style: isCode
          ? GoogleFonts.sourceCodePro(color: Colors.white, fontSize: 12)
          : GoogleFonts.inter(color: Colors.white, fontSize: 13)),
    );
  }

  Widget _fieldLabel(String label) => Text(label,
      style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2));

  Widget _buildTextField(TextEditingController ctrl) => TextField(
    controller: ctrl,
    style: const TextStyle(color: Colors.white, fontSize: 14),
    decoration: InputDecoration(fillColor: AppColors.bg, contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14)),
  );

  Widget _buildDropdown(List<String> items) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    decoration: BoxDecoration(color: AppColors.bg, borderRadius: BorderRadius.circular(8)),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: _selectedLang,
        dropdownColor: AppColors.card,
        items: items.map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 14)))).toList(),
        onChanged: (v) => setState(() => _selectedLang = v!),
      ),
    ),
  );
}