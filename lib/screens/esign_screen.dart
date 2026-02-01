import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/screens/enrollment_success_screen.dart';
import 'package:myapp/widgets/gradient_button.dart';
import 'package:myapp/utils/colors.dart';

class ESignScreen extends StatelessWidget {
  const ESignScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);

    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      appBar: AppBar(
        title: Text(tr.translate('eSign.title')),
        backgroundColor: AppColors.pageBackground,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Spacer(),
            const Icon(Icons.fingerprint, size: 80, color: AppColors.primaryBlue),
            const SizedBox(height: 24),
            Text(
              tr.translate('eSign.subtitle'),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 40),
            TextField(
              decoration: InputDecoration(
                labelText: tr.translate('eSign.enterAadhar'),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: tr.translate('eSign.enterOtp'),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              keyboardType: TextInputType.number,
            ),
            const Spacer(flex: 2),
            GradientButton(
              text: tr.translate('eSign.submit'),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const EnrollmentSuccessScreen()),
                  (Route<dynamic> route) => false, // Remove all previous routes
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
