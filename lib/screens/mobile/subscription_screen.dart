import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  // Mặc định chọn thanh toán theo năm để hiển thị ưu đãi "Save 20%"
  bool _isAnnual = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      // AppBar với nút Back (Back Button) theo đúng thiết kế
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Subscription',
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          children: [
            // 1. Header nâng cấp
            _buildUpgradeHeader(),
            const SizedBox(height: 32),

            // 2. Nút gạt chọn chu kỳ thanh toán
            _buildBillingToggle(),
            const SizedBox(height: 24),

            // 3. Danh sách các gói cước chính
            _buildPlanCard(
              title: 'Pro',
              price: _isAnnual ? '15.99' : '19.99',
              subtitle: 'For serious learners',
              features: ['Unlimited AI Tutor', '3D/AR Practice Labs', 'Basic Certificates'],
              isBestValue: false,
            ),
            const SizedBox(height: 16),
            _buildPlanCard(
              title: 'Max',
              price: _isAnnual ? '31.99' : '39.99',
              subtitle: 'Everything & more',
              features: ['All Pro Features', 'AWS/CompTIA Vouchers', 'Priority Mentorship'],
              isBestValue: true,
            ),

            const SizedBox(height: 40),

            // 4. Khu vực cửa hàng vật phẩm bổ trợ (Add-ons & Store)
            _buildAddonsHeader(),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.0,
              children: [
                _buildStoreItem('AWS Exam Pack', '\$45.00', Icons.cloud_outlined, Colors.blue),
                _buildStoreItem('CompTIA Pack', '\$35.00', Icons.security_outlined, Colors.green),
                _buildStoreItem('Streak Protect', '\$5.00', Icons.local_fire_department_outlined, Colors.orange),
                _buildStoreItem('AI Lab Credits', '\$12.00', Icons.auto_awesome_outlined, Colors.purple),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildUpgradeHeader() {
    return Column(
      children: [
        const CircleAvatar(
          radius: 30,
          backgroundColor: AppColors.primary,
          child: Icon(Icons.workspace_premium, color: Colors.white, size: 30),
        ),
        const SizedBox(height: 16),
        Text(
          'Upgrade to Pro/Max',
          style: GoogleFonts.inter(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        Text(
          'Unlock industry-recognized certificates and AI-powered learning paths.',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildBillingToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _toggleItem('Annual billing', _isAnnual, true),
          _toggleItem('Monthly', !_isAnnual, false),
        ],
      ),
    );
  }

  Widget _toggleItem(String label, bool active, bool value) {
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _isAnnual = value),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: active ? AppColors.bg : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Text(
                label,
                style: TextStyle(
                  color: active ? Colors.white : AppColors.textMuted,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              if (value)
                const Text(
                  'Save 20%',
                  style: TextStyle(color: AppColors.success, fontSize: 10, fontWeight: FontWeight.bold),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlanCard({
    required String title,
    required String price,
    required String subtitle,
    required List<String> features,
    required bool isBestValue,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isBestValue ? AppColors.primary : AppColors.cardBorder,
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isBestValue) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'BEST VALUE',
                style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
          ],
          Text(
            title,
            style: GoogleFonts.inter(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(
            subtitle,
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$$price',
                style: GoogleFonts.inter(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 6),
                child: Text('/mo', style: TextStyle(color: AppColors.textSecondary)),
              ),
            ],
          ),
          const SizedBox(height: 24),
          ...features.map((f) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(children: [
              const Icon(Icons.check_circle_outline, color: AppColors.success, size: 18),
              const SizedBox(width: 12),
              Text(f, style: const TextStyle(color: Colors.white, fontSize: 14)),
            ]),
          )).toList(),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: isBestValue ? AppColors.primary : AppColors.bg,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(
                'Get $title',
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddonsHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Add-ons & Store',
          style: GoogleFonts.inter(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const Icon(Icons.arrow_forward_ios, color: AppColors.textMuted, size: 14),
      ],
    );
  }

  Widget _buildStoreItem(String name, String price, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 12),
          Text(
            name,
            style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
          ),
          Text(
            price,
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
        ],
      ),
    );
  }
}