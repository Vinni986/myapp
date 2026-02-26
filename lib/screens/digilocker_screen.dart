import 'package:flutter/material.dart';
import 'package:myapp/providers/profile_provider.dart';
import 'package:myapp/services/auth_service.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class DigiLockerScreen extends StatefulWidget {
  const DigiLockerScreen({super.key});

  @override
  State<DigiLockerScreen> createState() => _DigiLockerScreenState();
}

class _DigiLockerScreenState extends State<DigiLockerScreen> {
  bool _isLoading = false;

  Future<void> _connectDigiLocker() async {
    setState(() => _isLoading = true);

    try {
      final url = Uri.parse(AuthService.getLoginUrl());

      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        _showError('Could not open DigiLocker');
      }
    } catch (e) {
      _showError('Error: $e');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _mockConnect() async {
    try {
      final url = Uri.parse(AuthService.getMockLoginUrl());

      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        _showError('Could not open mock login');
      }
    } catch (e) {
      _showError('Error: $e');
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: AppColors.errorRed),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);
    final profile = Provider.of<ProfileProvider>(context);
    final isLinked = profile.profile.isDigiLockerLinked;

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.translate('connect_digilocker')),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(
              isLinked ? Icons.check_circle : Icons.shield,
              size: 80,
              color: isLinked ? AppColors.successGreen : AppColors.primaryBlue,
            ),
            const SizedBox(height: 20),
            Text(
              isLinked
                  ? 'DigiLocker Connected!'
                  : tr.translate('login_digilocker'),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              isLinked
                  ? 'Logged in as: ${profile.profile.email ?? ""}'
                  : tr.translate('fetch_verified'),
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 40),
            if (isLinked) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.successGreen.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: AppColors.successGreen.withOpacity(0.3)),
                ),
                child: Column(
                  children: [
                    _infoRow('Name', profile.profile.fullName ?? 'N/A'),
                    const SizedBox(height: 8),
                    _infoRow('Email', profile.profile.email ?? 'N/A'),
                    const SizedBox(height: 8),
                    _infoRow('User ID',
                        profile.profile.strapiUserId?.toString() ?? 'N/A'),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/doc_wallet');
                },
                icon: const Icon(Icons.description, color: Colors.white),
                label: Text(
                  tr.translate('my_docs_button'),
                  style: const TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () async {
                  await profile.logoutDigiLocker();
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('DigiLocker disconnected'),
                        backgroundColor: AppColors.warningYellow,
                      ),
                    );
                  }
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.errorRed,
                  side: const BorderSide(color: AppColors.errorRed),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Disconnect DigiLocker'),
              ),
            ] else ...[
              ElevatedButton.icon(
                onPressed: _isLoading ? null : _connectDigiLocker,
                icon: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2),
                      )
                    : const Icon(Icons.account_balance, color: Colors.white),
                label: Text(
                  _isLoading
                      ? 'Opening DigiLocker...'
                      : tr.translate('login_aadhaar'),
                  style: const TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: _mockConnect,
                child: Text(
                  'Mock Connect (Testing)',
                  style: TextStyle(color: Colors.grey[400], fontSize: 12),
                ),
              ),
            ],
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.shield,
                    color: AppColors.successGreen, size: 16),
                const SizedBox(width: 8),
                Text(tr.translate('secure_verified'),
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              tr.translate('data_encrypted'),
              textAlign: TextAlign.center,
              style:
                  const TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: AppColors.textSecondary)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
      ],
    );
  }
}
