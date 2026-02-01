
import 'package:flutter/material.dart';
import 'package:myapp/models/scheme.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:provider/provider.dart';

class EligibilityResultsScreen extends StatelessWidget {
  const EligibilityResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);
    final results = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    final eligibleSchemes = (results?['eligible_schemes'] as List?)
        ?.map((scheme) => Scheme.fromJson(scheme))
        .toList() ?? [];
    final notEligibleSchemes = (results?['not_eligible_schemes'] as List?)
        ?.map((scheme) => Scheme.fromJson(scheme))
        .toList() ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.translate('screen.eligibilityResults')),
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
                  color: AppColors.successGreen.withAlpha(25),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Text(
                      "${tr.translate('eligibility.eligibleFor')} ${eligibleSchemes.length} ${tr.translate('eligibility.schemes')}! 🎉",
                      style: const TextStyle(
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
                  Text(
                    tr.translate('eligibility.eligibleSchemes'),
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.successGreen,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      eligibleSchemes.length.toString(),
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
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
                  return _buildSchemeCard(context, scheme, tr);
                },
              ),
              const SizedBox(height: 24),
              ExpansionTile(
                title: Text("${tr.translate('eligibility.notEligible')} (${notEligibleSchemes.length})"),
                children: notEligibleSchemes.map((scheme) => _buildSchemeCard(context, scheme, tr, isEligible: false)).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSchemeCard(BuildContext context, Scheme scheme, TranslationService tr, {bool isEligible = true}) {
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
            if (isEligible)
            ElevatedButton(
              onPressed: () {
                if (!context.mounted) return;
                Navigator.pushNamed(context, '/scheme_details', arguments: scheme);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: Colors.white,
              ),
              child: Text(tr.translate('button.apply')),
            ),
          ],
        ),
      ),
    );
  }

  Color _getColor(String? color) {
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
