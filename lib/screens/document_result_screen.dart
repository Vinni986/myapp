
import 'package:flutter/material.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:provider/provider.dart';

class DocumentResultScreen extends StatelessWidget {
  const DocumentResultScreen({super.key});

  void _confirmDetails(BuildContext context) {
    final tr = Provider.of<TranslationService>(context, listen: false);
    if (!context.mounted) return;
    Navigator.popUntil(context, ModalRoute.withName('/doc_wallet'));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(tr.translate('documents.added_successfully')),
        backgroundColor: AppColors.successGreen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(tr.translate('verify_details')),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildSuccessBanner(tr),
            const SizedBox(height: 24),
            _buildExtractedInfoCard(tr),
            const SizedBox(height: 24),
            _buildDocumentPreview(tr),
            const Spacer(),
            ElevatedButton(
              onPressed: () => _confirmDetails(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(tr.translate('confirm_details'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessBanner(TranslationService tr) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.successGreen.withAlpha((255 * 0.1).round()),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: AppColors.successGreen, size: 30),
          const SizedBox(width: 12),
          Text(
            tr.translate('scanned_successfully'),
            style: const TextStyle(
              color: AppColors.successGreen,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExtractedInfoCard(TranslationService tr) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(tr.translate('extracted_information'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildInfoRow(tr.translate('name'), "Rajesh Kumar"),
            _buildInfoRow(tr.translate('document_number'), "XXXX XXXX 1234"),
            _buildInfoRow(tr.translate('dob'), "02/05/1993"),
            _buildInfoRow(tr.translate('address'), "123, Main Street, City..."),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textSecondary)),
          Row(
            children: [
              Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(width: 8),
              const Icon(Icons.edit, size: 16, color: AppColors.primaryBlue),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentPreview(TranslationService tr) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 150,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(child: Text(tr.translate('document_preview'))), 
        ),
        TextButton(
          onPressed: () {},
          child: Text(tr.translate('view_full_image'), style: const TextStyle(color: AppColors.primaryBlue)),
        ),
      ],
    );
  }
}
