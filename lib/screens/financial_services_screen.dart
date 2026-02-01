
import 'package:flutter/material.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:provider/provider.dart';

class FinancialServicesScreen extends StatelessWidget {
  const FinancialServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(tr.translate('financialSupportTitle')),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primaryBlue.withAlpha(25),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lightbulb_outline, color: AppColors.primaryBlue),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      tr.translate('preApprovedOptions'),
                      style: const TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildServiceCard(
              context,
              icon: Icons.currency_rupee,
              iconColor: Colors.orange,
              title: tr.translate('emergencyLoanTitle'),
              subtitle1: tr.translate('emergencyLoanSubtitle1'),
              subtitle2: tr.translate('emergencyLoanSubtitle2'),
              buttonLabel: tr.translate('applyButton'),
              onButtonPressed: () {},
            ),
            _buildServiceCard(
              context,
              icon: Icons.shield,
              iconColor: Colors.blue,
              title: tr.translate('accidentInsuranceTitle'),
              subtitle1: tr.translate('accidentInsuranceSubtitle1'),
              subtitle2: tr.translate('accidentInsuranceSubtitle2'),
              buttonLabel: tr.translate('viewPlansButton'),
              isOutlinedButton: true,
              onButtonPressed: () {},
            ),
            _buildServiceCard(
              context,
              icon: Icons.favorite,
              iconColor: Colors.red,
              title: tr.translate('healthInsuranceTitle'),
              subtitle1: tr.translate('healthInsuranceSubtitle1'),
              subtitle2: tr.translate('healthInsuranceSubtitle2'),
              buttonLabel: tr.translate('viewPlansButton'),
              isOutlinedButton: true,
              onButtonPressed: () {},
            ),
            _buildServiceCard(
              context,
              icon: Icons.account_balance,
              iconColor: Colors.green,
              title: tr.translate('pensionTitle'),
              subtitle1: tr.translate('pensionSubtitle1'),
              subtitle2: tr.translate('pensionSubtitle2'),
              buttonLabel: tr.translate('enrollButton'),
              onButtonPressed: () {},
            ),
            const SizedBox(height: 32),
            Text(tr.translate('poweredBy'), style: const TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(tr.translate('partnerA')),
                const SizedBox(width: 16),
                Text(tr.translate('partnerB')),
                const SizedBox(width: 16),
                Text(tr.translate('partnerC')),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildServiceCard(BuildContext context, {required IconData icon, required Color iconColor, required String title, required String subtitle1, required String subtitle2, required String buttonLabel, bool isOutlinedButton = false, required VoidCallback onButtonPressed,}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: iconColor.withAlpha(25),
              radius: 24,
              child: Icon(icon, color: iconColor),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(subtitle1, style: const TextStyle(fontWeight: FontWeight.w500)),
                  const SizedBox(height: 4),
                  Text(subtitle2, style: const TextStyle(color: AppColors.textSecondary)),
                ],
              ),
            ),
            const SizedBox(width: 16),
            isOutlinedButton
                ? OutlinedButton(
                    onPressed: onButtonPressed,
                    child: Text(buttonLabel),
                  )
                : ElevatedButton(
                    onPressed: onButtonPressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(buttonLabel),
                  ),
          ],
        ),
      ),
    );
  }
}
