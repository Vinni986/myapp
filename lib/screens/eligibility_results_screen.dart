// lib/screens/eligibility_results_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:myapp/models/scheme.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class EligibilityResultsScreen extends StatelessWidget {
  const EligibilityResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);
    final results =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;

    final eligibleSchemes = (results?['eligible_schemes'] as List?)
            ?.map((scheme) => Scheme.fromJson(scheme as Map<String, dynamic>))
            .toList() ??
        [];

    final notEligibleSchemes = (results?['not_eligible_schemes'] as List?)
            ?.map((scheme) => Scheme.fromJson(scheme as Map<String, dynamic>))
            .toList() ??
        [];

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.translate('screen.eligibilityResults')),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: eligibleSchemes.isEmpty
          ? _buildEmptyState(context, tr)
          : _buildResultsList(context, tr, eligibleSchemes, notEligibleSchemes),
    );
  }

  Widget _buildEmptyState(BuildContext context, TranslationService tr) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 80, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              tr.translate('eligibility.noSchemes'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              tr.translate('eligibility.noSchemesSubtitle'),
              style: const TextStyle(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: Colors.white,
              ),
              child: Text(tr.translate('eligibility.tryAgain')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultsList(
    BuildContext context,
    TranslationService tr,
    List<Scheme> eligibleSchemes,
    List<Scheme> notEligibleSchemes,
  ) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSuccessBanner(tr, eligibleSchemes.length),
            const SizedBox(height: 20),
            Row(
              children: [
                Text(
                  tr.translate('eligibility.eligibleSchemes'),
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    eligibleSchemes.length.toString(),
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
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
                return _buildSchemeCard(context, eligibleSchemes[index], tr);
              },
            ),
            if (notEligibleSchemes.isNotEmpty) ...[
              const SizedBox(height: 24),
              ExpansionTile(
                title: Text(
                  "${tr.translate('eligibility.notEligible')} (${notEligibleSchemes.length})",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                children: notEligibleSchemes
                    .map((scheme) => _buildSchemeCard(context, scheme, tr,
                        isEligible: false))
                    .toList(),
              ),
            ],
            const SizedBox(height: 24),
            _buildBottomActions(context, tr),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessBanner(TranslationService tr, int count) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.green.shade50, Colors.green.shade100],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.green.shade600,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '🎉 ${tr.translate('eligibility.eligibleFor')} $count ${tr.translate('eligibility.schemes')}!',
                  style: TextStyle(
                    color: Colors.green.shade800,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tr.translate('eligibility.reviewAndApply'),
                  style: TextStyle(color: Colors.green.shade700, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSchemeCard(
    BuildContext context,
    Scheme scheme,
    TranslationService tr, {
    bool isEligible = true,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _getColor(scheme.iconColor).withAlpha(30),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getIcon(scheme.tags),
                    color: _getColor(scheme.iconColor),
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        scheme.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          scheme.schemeLevelDisplay,
                          style: TextStyle(
                              fontSize: 11, color: Colors.blue.shade700),
                        ),
                      ),
                    ],
                  ),
                ),
                if (scheme.score != null && isEligible)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getScoreColor(scheme.score!),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${scheme.score}',
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              scheme.description,
              style: const TextStyle(
                  color: AppColors.textSecondary, fontSize: 13, height: 1.4),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),
            if (scheme.benefits != null && scheme.benefits!.isNotEmpty) ...[
              Text(
                tr.translate('schemeDetails.benefits'),
                style:
                    const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              ),
              const SizedBox(height: 6),
              ...scheme.benefitsList.take(2).map((benefit) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.check_circle,
                            size: 16, color: Colors.green.shade600),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(benefit,
                              style: const TextStyle(fontSize: 12),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                        ),
                      ],
                    ),
                  )),
              if (scheme.benefitsList.length > 2)
                Text(
                  '+${scheme.benefitsList.length - 2} more benefits',
                  style: TextStyle(
                      fontSize: 12,
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.w500),
                ),
            ],
            const SizedBox(height: 12),
            if (scheme.tags != null)
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: scheme.tagsList.take(4).map((tag) {
                  return Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text('#$tag',
                        style: TextStyle(
                            fontSize: 11, color: Colors.grey.shade600)),
                  );
                }).toList(),
              ),
            const SizedBox(height: 12),
            if (isEligible)
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          '/scheme_details',
                          arguments: scheme,
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primaryBlue,
                        side: const BorderSide(color: AppColors.primaryBlue),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(tr.translate('eligibility.viewDetails')),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _handleApply(context, scheme, tr),
                      icon: const Icon(Icons.open_in_new, size: 16),
                      label: Text(tr.translate('button.apply')),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  void _handleApply(
    BuildContext context,
    Scheme scheme,
    TranslationService tr,
  ) {
    if (scheme.schemeLink != null && scheme.schemeLink!.isNotEmpty) {
      showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (bottomSheetContext) {
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _getColor(scheme.iconColor).withAlpha(30),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _getIcon(scheme.tags),
                    color: _getColor(scheme.iconColor),
                    size: 32,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  tr.translate('eligibility.applyingFor'),
                  style: const TextStyle(
                      color: AppColors.textSecondary, fontSize: 14),
                ),
                const SizedBox(height: 4),
                Text(
                  scheme.name,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.link, size: 16, color: Colors.grey.shade600),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          scheme.schemeLink!,
                          style: TextStyle(
                              fontSize: 13, color: Colors.grey.shade600),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  tr.translate('eligibility.redirectInfo'),
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(bottomSheetContext),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.textSecondary,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(tr.translate('close')),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pop(bottomSheetContext);
                          _openUrl(context, scheme.schemeLink!, tr);
                        },
                        icon: const Icon(Icons.open_in_browser, size: 18),
                        label: Text(tr.translate('eligibility.openWebsite')),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          );
        },
      );
    } else {
      Navigator.pushNamed(context, '/application_form', arguments: scheme);
    }
  }

  Future<void> _openUrl(
    BuildContext context,
    String url,
    TranslationService tr,
  ) async {
    try {
      final uri = Uri.parse(url);
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && context.mounted) {
        await launchUrl(uri, mode: LaunchMode.inAppBrowserView);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${tr.translate('eligibility.cantOpenUrl')}: $url'),
            backgroundColor: Colors.red,
            action: SnackBarAction(
              label: tr.translate('eligibility.copyLink'),
              textColor: Colors.white,
              onPressed: () {
                _copyToClipboard(context, url, tr);
              },
            ),
          ),
        );
      }
    }
  }

  // ═══════════════════════════════════════
  // FIXED: No import inside method
  // ═══════════════════════════════════════
  void _copyToClipboard(
    BuildContext context,
    String text,
    TranslationService tr,
  ) {
    Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(tr.translate('copied')),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  Widget _buildBottomActions(BuildContext context, TranslationService tr) {
    return Column(
      children: [
        OutlinedButton.icon(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.refresh),
          label: Text(tr.translate('eligibility.recheckEligibility')),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.primaryBlue,
            minimumSize: const Size(double.infinity, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: () {
            Navigator.pushNamedAndRemoveUntil(
                context, '/dashboard', (route) => false);
          },
          child: Text(tr.translate('enrollment.goToDashboard')),
        ),
      ],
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

  IconData _getIcon(String? tags) {
    if (tags == null) return Icons.shield;
    if (tags.contains('health')) return Icons.local_hospital;
    if (tags.contains('insurance')) return Icons.security;
    if (tags.contains('pension')) return Icons.elderly;
    if (tags.contains('housing')) return Icons.home;
    if (tags.contains('food')) return Icons.restaurant;
    if (tags.contains('disability')) return Icons.accessible;
    return Icons.shield;
  }

  Color _getScoreColor(int score) {
    if (score >= 10) return Colors.green.shade600;
    if (score >= 6) return Colors.orange.shade600;
    return Colors.grey.shade600;
  }
}
