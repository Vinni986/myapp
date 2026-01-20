
import 'package:flutter/material.dart';
import 'package:myapp/utils/colors.dart';

class DocumentResultScreen extends StatelessWidget {
  const DocumentResultScreen({super.key});

  void _confirmDetails(BuildContext context) {
    Navigator.popUntil(context, ModalRoute.withName('/doc_wallet'));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Document Added Successfully!"),
        backgroundColor: AppColors.successGreen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Verify Details"),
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
            _buildSuccessBanner(),
            const SizedBox(height: 24),
            _buildExtractedInfoCard(),
            const SizedBox(height: 24),
            _buildDocumentPreview(),
            const Spacer(),
            ElevatedButton(
              onPressed: () => _confirmDetails(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Confirm Details", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessBanner() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.successGreen.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Row(
        children: [
          Icon(Icons.check_circle, color: AppColors.successGreen, size: 30),
          SizedBox(width: 12),
          Text(
            "Document Scanned Successfully",
            style: TextStyle(
              color: AppColors.successGreen,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExtractedInfoCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Extracted Information", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildInfoRow("Name", "Rajesh Kumar"),
            _buildInfoRow("Document Number", "XXXX XXXX 1234"),
            _buildInfoRow("Date of Birth", "02/05/1993"),
            _buildInfoRow("Address", "123, Main Street, City..."),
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

  Widget _buildDocumentPreview() {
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
          child: const Center(child: Text("Document Preview")), 
        ),
        TextButton(
          onPressed: () {},
          child: const Text("View Full Image", style: TextStyle(color: AppColors.primaryBlue)),
        ),
      ],
    );
  }
}
