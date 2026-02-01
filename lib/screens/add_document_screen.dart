
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';

class AddDocumentScreen extends StatefulWidget {
  const AddDocumentScreen({super.key});

  @override
  State<AddDocumentScreen> createState() => _AddDocumentScreenState();
}

class _AddDocumentScreenState extends State<AddDocumentScreen> {
  String? _selectedDocumentType;

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);

    final List<Map<String, String>> documentTypes = [
      {'key': 'aadhaar', 'label': tr.translate('aadhaar')},
      {'key': 'pan', 'label': tr.translate('pan')},
      {'key': 'address_proof', 'label': tr.translate('address_proof')},
      {'key': 'driving_license', 'label': tr.translate('driving_license')},
      {'key': 'bank_passbook', 'label': tr.translate('bank_passbook')},
      {'key': 'ration_card', 'label': tr.translate('ration_card')},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.translate('addDocumentTitle')),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tr.translate('addDocumentSubtitle'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            ...documentTypes.map((doc) {
              final isSelected = _selectedDocumentType == doc['key'];
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: isSelected
                      ? AppColors.primaryBlue
                      : AppColors.textSecondary,
                ),
                title: Text(
                  doc['label']!,
                  style: TextStyle(
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                onTap: () {
                  setState(() {
                    _selectedDocumentType = doc['key'];
                  });
                },
              );
            }),

            const SizedBox(height: 30),
            Text(
              tr.translate('uploadButton'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildUploadOptionCard(
              context,
              icon: Icons.phone_android,
              title: tr.translate('uploadButton'),
              subtitle: tr.translate('capture'),
              onTap: () {
                if (_selectedDocumentType == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text(tr.translate('select_type_first'))),
                  );
                  return;
                }
                Navigator.pushNamed(
                  context,
                  '/document_capture',
                  arguments: _selectedDocumentType,
                );
              },
            ),
            const SizedBox(height: 16),
            _buildUploadOptionCard(
              context,
              icon: Icons.lock,
              title: tr.translate('digilockerButton'),
              subtitle: tr.translate('fetch_verified'),
              onTap: () {
                Navigator.pushNamed(context, '/digilocker');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUploadOptionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(icon, size: 40, color: AppColors.primaryBlue),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}
