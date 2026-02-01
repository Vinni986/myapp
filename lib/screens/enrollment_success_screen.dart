import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/screens/dashboard_screen.dart';
import 'package:myapp/widgets/gradient_button.dart';
import 'package:myapp/utils/colors.dart';

class EnrollmentSuccessScreen extends StatelessWidget {
  const EnrollmentSuccessScreen({super.key});

  final String _applicationId = '#SCS123456789'; // Mock application ID

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);

    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              _buildSuccessIcon(),
              const SizedBox(height: 32),
              Text(
                tr.translate('enrollment.successTitle'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                tr.translate('enrollment.successSubtitle'),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 32),
              _buildApplicationId(context, tr),
              const SizedBox(height: 40),
              _buildNextSteps(tr),
              const Spacer(flex: 2),
              GradientButton(
                text: tr.translate('enrollment.goToDashboard'),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const DashboardScreen()),
                    (Route<dynamic> route) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessIcon() {
    return const CircleAvatar(
      radius: 50,
      backgroundColor: AppColors.successGreen,
      child: Icon(Icons.check_rounded, color: Colors.white, size: 60),
    );
  }

  Widget _buildApplicationId(BuildContext context, TranslationService tr) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tr.translate('enrollment.applicationId'),
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
              ),
              const SizedBox(height: 4),
              Text(
                _applicationId,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.copy_outlined, color: AppColors.primaryBlue),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: _applicationId));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(tr.translate('copied'))),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNextSteps(TranslationService tr) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tr.translate('enrollment.whatsNext'),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 20),
        _buildStep(
          icon: Icons.check_circle,
          color: AppColors.successGreen,
          title: tr.translate('enrollment.step1Title'),
          subtitle: tr.translate('enrollment.step1Subtitle'),
        ),
        _buildStep(
          icon: Icons.hourglass_top_rounded,
          color: AppColors.warningYellow,
          title: tr.translate('enrollment.step2Title'),
          subtitle: tr.translate('enrollment.step2Subtitle'),
        ),
        _buildStep(
          icon: Icons.hourglass_bottom_rounded,
          color: AppColors.warningYellow,
          title: tr.translate('enrollment.step3Title'),
          subtitle: tr.translate('enrollment.step3Subtitle'),
        ),
        _buildStep(
          icon: Icons.verified_user_rounded,
          color: AppColors.primaryBlue,
          title: tr.translate('enrollment.step4Title'),
          subtitle: tr.translate('enrollment.step4Subtitle'),
        ),
      ],
    );
  }

  Widget _buildStep({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 2),
              Text(subtitle, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
            ],
          ),
        ],
      ),
    );
  }
}
