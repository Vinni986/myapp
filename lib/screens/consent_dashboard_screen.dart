
import 'package:flutter/material.dart';
import 'package:myapp/models/consent.dart';
import 'package:myapp/utils/colors.dart';

class ConsentDashboardScreen extends StatefulWidget {
  const ConsentDashboardScreen({super.key});

  @override
  State<ConsentDashboardScreen> createState() => _ConsentDashboardScreenState();
}

class _ConsentDashboardScreenState extends State<ConsentDashboardScreen> {
  late List<Consent> _consentItems;

  @override
  void initState() {
    super.initState();
    _consentItems = [
      Consent(
        id: 'digilocker',
        title: "DigiLocker Access",
        description: "Access to fetch government documents",
        isGranted: true,
        updatedAt: DateTime.now(),
      ),
      Consent(
        id: 'earnings',
        title: "Platform Earnings Data",
        description: "Share earnings for loan eligibility",
        isGranted: true,
        updatedAt: DateTime.now(),
      ),
      Consent(
        id: 'enrollment',
        title: "Scheme Enrollment Sharing",
        description: "Share enrollment status with partners",
        isGranted: true,
        updatedAt: DateTime.now(),
      ),
      Consent(
        id: 'financial',
        title: "Financial Partners Access",
        description: "Share data with loan/insurance partners",
        isGranted: false,
        updatedAt: DateTime.now(),
      ),
    ];
  }

  void _toggleConsent(String id, bool value) {
    setState(() {
      final consent = _consentItems.firstWhere((item) => item.id == id);
      consent.isGranted = value;
      consent.updatedAt = DateTime.now();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Data Permissions"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeaderCard(),
            const SizedBox(height: 16),
            ..._consentItems
                .map((consent) => _buildConsentToggleCard(consent))
                .toList(),
            const Divider(height: 32),
            _buildDataActions(),
            const SizedBox(height: 24),
            const Text(
              "Last updated: 15 Jan 2025", // This can be dynamic
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: const Padding(
          padding: EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(Icons.shield_outlined, size: 40, color: AppColors.primaryBlue),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Control how your data is shared",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "You can revoke access anytime",
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildConsentToggleCard(Consent consent) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(consent.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 4),
            Text(consent.description, style: const TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () => _toggleConsent(consent.id, !consent.isGranted),
                  child: Text(
                    consent.isGranted ? "Revoke" : "Enable",
                    style: TextStyle(color: consent.isGranted ? Colors.red : AppColors.primaryBlue),
                  ),
                ),
                Switch(
                  value: consent.isGranted,
                  onChanged: (value) => _toggleConsent(consent.id, value),
                  activeColor: AppColors.successGreen,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildDataActions() {
    return Column(
      children: [
        TextButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.download, color: AppColors.primaryBlue),
          label: const Text("Download My Data", style: TextStyle(color: AppColors.primaryBlue)),
        ),
        TextButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.delete_outline, color: Colors.red),
          label: const Text("Delete My Account", style: TextStyle(color: Colors.red)),
        ),
      ],
    );
  }
}
