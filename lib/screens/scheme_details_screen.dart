
import 'package:flutter/material.dart';
import 'package:myapp/models/scheme.dart';
import 'package:myapp/utils/colors.dart';

class SchemeDetailsScreen extends StatelessWidget {
  const SchemeDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ModalRoute.of(context)!.settings.arguments as Scheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(scheme.name),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.share),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderCard(scheme),
            const SizedBox(height: 24),
            _buildSectionTitle("Benefits"),
            const SizedBox(height: 16),
            _buildBenefitItem("₹5 Lakh health coverage per year"),
            _buildBenefitItem("Cashless treatment at hospitals"),
            _buildBenefitItem("No age limit for enrollment"),
            _buildBenefitItem("Family coverage included"),
            const SizedBox(height: 24),
            _buildSectionTitle("Your Eligibility"),
            const SizedBox(height: 16),
            _buildEligibilityChip("Income eligible"),
            _buildEligibilityChip("Age eligible"),
            _buildEligibilityChip("Documents ready"),
            const SizedBox(height: 24),
            _buildSectionTitle("Required Documents"),
            const SizedBox(height: 16),
            _buildDocumentItem("Aadhaar Card", true),
            _buildDocumentItem("Address Proof", true),
            _buildDocumentItem("Income Certificate (auto-generated)", false),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, '/application_form');
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryBlue,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text("Apply Now"),
        ),
      ),
    );
  }

  Widget _buildHeaderCard(Scheme scheme) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: _getColor(scheme.iconColor),
              child: const Icon(Icons.shield, color: Colors.white, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    scheme.name,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    scheme.ministry,
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildBenefitItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          const Text("• ", style: TextStyle(fontSize: 18)),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }

  Widget _buildEligibilityChip(String label) {
    return Chip(
      label: Text(label),
      avatar: const Icon(Icons.check_circle, color: AppColors.successGreen),
      backgroundColor: AppColors.successGreen.withOpacity(0.1),
    );
  }

  Widget _buildDocumentItem(String name, bool verified) {
    return Row(
      children: [
        Text(name, style: const TextStyle(fontSize: 16)),
        if (verified)
          const Row(
            children: [
              SizedBox(width: 8),
              Icon(Icons.check, color: AppColors.successGreen, size: 16),
              Text("(verified)",
                  style: TextStyle(color: AppColors.successGreen)),
            ],
          )
      ],
    );
  }

  Color _getColor(String color) {
    switch (color) {
      case 'orange':
        return Colors.orange;
      default:
        return AppColors.primaryBlue;
    }
  }
}
