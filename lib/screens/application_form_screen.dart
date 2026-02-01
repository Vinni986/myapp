import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/screens/esign_screen.dart';
import 'package:myapp/widgets/gradient_button.dart';
import 'package:myapp/utils/colors.dart';

class ApplicationFormScreen extends StatefulWidget {
  const ApplicationFormScreen({super.key});

  @override
  State<ApplicationFormScreen> createState() => _ApplicationFormScreenState();
}

class _ApplicationFormScreenState extends State<ApplicationFormScreen> {
  // Mock data - in a real app, this would come from a user model or state
  final String _aadharNumber = '**** **** 3456';
  final String _fullName = 'Rajesh Kumar';
  final String _dob = '15/08/1990';

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);

    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      appBar: AppBar(
        title: Text(tr.translate('applicationForm.title')),
        backgroundColor: AppColors.pageBackground,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              tr.translate('applicationForm.subtitle'),
              style: const TextStyle(color: AppColors.textSecondary, fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            _buildInfoCard(tr),
            const Spacer(),
            GradientButton(
              text: tr.translate('applicationForm.confirmAndProceed'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ESignScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(TranslationService tr) {
    return Card(
      elevation: 2,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildDetailRow(
              tr.translate('applicationForm.confirmAadhar'),
              _aadharNumber,
            ),
            const Divider(height: 30, color: AppColors.border),
            _buildDetailRow(
              tr.translate('applicationForm.confirmName'),
              _fullName,
            ),
            const Divider(height: 30, color: AppColors.border),
            _buildDetailRow(
              tr.translate('applicationForm.confirmDob'),
              _dob,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 15),
        ),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
