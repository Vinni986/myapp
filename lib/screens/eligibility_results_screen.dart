
import 'package:flutter/material.dart';
import 'package:myapp/models/scheme.dart';
import 'package:myapp/utils/colors.dart';

class EligibilityResultsScreen extends StatelessWidget {
  const EligibilityResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Scheme> eligibleSchemes = [
      Scheme(
        id: '1',
        name: 'Ayushman Bharat',
        ministry: 'Ministry of Health & Family Welfare',
        description: 'Free health insurance up to ₹5 Lakh',
        benefits: [],
        eligibility: [],
        isEligible: true,
        iconColor: 'orange',
      ),
      Scheme(
        id: '2',
        name: 'PM Suraksha Bima Yojana',
        ministry: '',
        description: 'Accident insurance at ₹20/year',
        benefits: [],
        eligibility: [],
        isEligible: true,
        iconColor: 'blue',
      ),
      Scheme(
        id: '3',
        name: 'E-Shram Card',
        ministry: '',
        description: 'Unorganized worker registration',
        benefits: [],
        eligibility: [],
        isEligible: true,
        iconColor: 'green',
      ),
      Scheme(
        id: '4',
        name: 'PM Shram Yogi Mandhan',
        ministry: '',
        description: 'Pension scheme for workers',
        benefits: [],
        eligibility: [],
        isEligible: true,
        iconColor: 'purple',
      ),
      Scheme(
        id: '5',
        name: 'State Gig Worker Scheme',
        ministry: '',
        description: 'Monthly allowance & benefits',
        benefits: [],
        eligibility: [],
        isEligible: true,
        iconColor: 'teal',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Eligibility"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.successGreen.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Text(
                      "You are eligible for 5 schemes! 🎉",
                      style: TextStyle(
                        color: AppColors.successGreen,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  const Text(
                    "Eligible Schemes",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.successGreen,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      "5",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: eligibleSchemes.length,
                itemBuilder: (context, index) {
                  final scheme = eligibleSchemes[index];
                  return _buildSchemeCard(context, scheme);
                },
              ),
              const SizedBox(height: 24),
              ExpansionTile(
                title: const Text("Not Eligible (2)"),
                children: const [],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSchemeCard(BuildContext context, Scheme scheme) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: _getColor(scheme.iconColor),
              child: const Icon(Icons.shield, color: Colors.white),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    scheme.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    scheme.description,
                    style: const TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            OutlinedButton(
              onPressed: () {},
              child: const Text("View"),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/scheme_details', arguments: scheme);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: Colors.white,
              ),
              child: const Text("Apply"),
            ),
          ],
        ),
      ),
    );
  }

  Color _getColor(String color) {
    switch (color) {
      case 'orange':
        return Colors.orange;
      case 'blue':
        return Colors.blue;
      case 'green':
        return Colors.green;
      case 'purple':
        return Colors.purple;
      case 'teal':
        return Colors.teal;
      default:
        return AppColors.primaryBlue;
    }
  }
}
