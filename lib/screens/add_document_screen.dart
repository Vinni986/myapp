
import 'package:flutter/material.dart';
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
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Document"),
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
            const Text(
              "Select Document Type",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ..._buildDocumentTypeList(),
            const SizedBox(height: 30),
            const Text(
              "How would you like to add?",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildUploadOptionCard(
              context,
              icon: Icons.phone_android,
              title: "Upload from Phone",
              subtitle: "Take photo or select from gallery",
              onTap: () {
                Navigator.pushNamed(context, '/document_capture');
              },
            ),
            const SizedBox(height: 16),
            _buildUploadOptionCard(
              context,
              icon: Icons.lock,
              title: "Connect DigiLocker",
              subtitle: "Fetch verified documents directly",
              onTap: () {
                Navigator.pushNamed(context, '/digilocker');
              },
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildDocumentTypeList() {
    final List<String> documentTypes = [
      'Aadhaar Card',
      'PAN Card',
      'Address Proof',
      'Driving License',
      'Bank Passbook',
      'Vehicle RC',
    ];

    return documentTypes
        .map((type) => RadioListTile<String>(
              title: Text(type),
              value: type,
              groupValue: _selectedDocumentType,
              onChanged: (value) {
                setState(() {
                  _selectedDocumentType = value;
                });
              },
            ))
        .toList();
  }

  Widget _buildUploadOptionCard(BuildContext context, {required IconData icon, required String title, required String subtitle, required VoidCallback onTap}) {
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
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(subtitle, style: const TextStyle(color: AppColors.textSecondary)),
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
