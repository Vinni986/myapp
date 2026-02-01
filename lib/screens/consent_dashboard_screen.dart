import 'package:flutter/material.dart';
import 'package:myapp/models/consent.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class ConsentDashboardScreen extends StatefulWidget {
  const ConsentDashboardScreen({super.key});

  @override
  State<ConsentDashboardScreen> createState() => _ConsentDashboardScreenState();
}

class _ConsentDashboardScreenState extends State<ConsentDashboardScreen> {
  late List<Consent> _consentItems;
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final tr = Provider.of<TranslationService>(context, listen: false);
    _consentItems = [
      Consent(
        id: 'digilocker',
        title: tr.translate('digilockerAccess'),
        description: tr.translate('digilockerAccessDescription'),
        isGranted: true,
        updatedAt: DateTime.now(),
      ),
      Consent(
        id: 'earnings',
        title: tr.translate('platformEarningsData'),
        description: tr.translate('platformEarningsDataDescription'),
        isGranted: true,
        updatedAt: DateTime.now(),
      ),
      Consent(
        id: 'enrollment',
        title: tr.translate('schemeEnrollmentSharing'),
        description: tr.translate('schemeEnrollmentSharingDescription'),
        isGranted: true,
        updatedAt: DateTime.now(),
      ),
      Consent(
        id: 'financial',
        title: tr.translate('financialPartnersAccess'),
        description: tr.translate('financialPartnersAccessDescription'),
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
    final tr = Provider.of<TranslationService>(context);
    final lastUpdatedDate = DateFormat('dd MMM yyyy').format(DateTime.now());

    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text(tr.translate('consentDashboardTitle')),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: AppColors.pageBackground,
        elevation: 0,
      ),
      backgroundColor: AppColors.pageBackground,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              _buildHeaderCard(tr),
              const SizedBox(height: 24),
              ..._consentItems.map((consent) => _buildConsentToggleCard(consent, tr)),
              const SizedBox(height: 16),
              const Divider(height: 32, color: AppColors.border),
              _buildDataActions(tr),
              const SizedBox(height: 24),
              Text(
                tr.translate('lastUpdated').replaceFirst('{date}', lastUpdatedDate),
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard(TranslationService tr) {
    return Card(
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            const Icon(Icons.shield_outlined, size: 40, color: AppColors.primaryBlue),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr.translate('consentHeader'),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    tr.translate('revokeAnytime'),
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConsentToggleCard(Consent consent, TranslationService tr) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 1,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 8, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(consent.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textPrimary)),
            const SizedBox(height: 8),
            Text(consent.description, style: const TextStyle(color: AppColors.textSecondary, fontSize: 14)),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => _toggleConsent(consent.id, !consent.isGranted),
                  child: Text(
                    consent.isGranted ? tr.translate('revoke') : tr.translate('enable'),
                    style: TextStyle(color: consent.isGranted ? AppColors.errorRed : AppColors.primaryBlue, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 8),
                Switch(
                  value: consent.isGranted,
                  onChanged: (value) => _toggleConsent(consent.id, value),
                  activeTrackColor: AppColors.successGreen.withAlpha(100),
                  activeThumbImage: const AssetImage('assets/images/thumb.png'),
                  inactiveThumbColor: AppColors.border,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildDataActions(TranslationService tr) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.download_outlined, color: AppColors.primaryBlue),
          label: Text(tr.translate('downloadMyData'), style: const TextStyle(color: AppColors.primaryBlue, fontSize: 16, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 8),
        TextButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.delete_outline, color: AppColors.errorRed),
          label: Text(tr.translate('deleteMyAccount'), style: const TextStyle(color: AppColors.errorRed, fontSize: 16, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}
