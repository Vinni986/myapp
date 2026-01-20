
import 'package:flutter/material.dart';
import 'package:myapp/utils/colors.dart';

class FinancialServicesScreen extends StatelessWidget {
  const FinancialServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Financial Support"),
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
                color: AppColors.primaryBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.lightbulb_outline, color: AppColors.primaryBlue),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "💡 Pre-approved options based on your profile",
                      style: TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold),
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
              title: "Emergency Loan",
              subtitle1: "₹3,000 - ₹10,000",
              subtitle2: "Quick disbursement in 24 hours",
              buttonLabel: "Apply",
              onButtonPressed: () {},
            ),
            _buildServiceCard(
              context,
              icon: Icons.shield,
              iconColor: Colors.blue,
              title: "Accident Insurance",
              subtitle1: "Coverage up to ₹2 Lakh",
              subtitle2: "Premium starting ₹20/month",
              buttonLabel: "View Plans",
              isOutlinedButton: true,
              onButtonPressed: () {},
            ),
            _buildServiceCard(
              context,
              icon: Icons.favorite,
              iconColor: Colors.red,
              title: "Health Insurance",
              subtitle1: "Family coverage available",
              subtitle2: "Starting ₹500/month",
              buttonLabel: "View Plans",
              isOutlinedButton: true,
              onButtonPressed: () {},
            ),
            _buildServiceCard(
              context,
              icon: Icons.account_balance,
              iconColor: Colors.green,
              title: "NPS Lite - Pension",
              subtitle1: "Secure your retirement",
              subtitle2: "Government co-contribution",
              buttonLabel: "Enroll",
              onButtonPressed: () {},
            ),
            const SizedBox(height: 32),
            const Text("Powered by", style: TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 8),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Partner A"),
                SizedBox(width: 16),
                Text("Partner B"),
                SizedBox(width: 16),
                Text("Partner C"),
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
              backgroundColor: iconColor.withOpacity(0.1),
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
