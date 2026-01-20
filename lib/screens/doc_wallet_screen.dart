
import 'package:flutter/material.dart';
import 'package:myapp/models/document.dart';
import 'package:myapp/utils/colors.dart';

class DocWalletScreen extends StatelessWidget {
  const DocWalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data for documents
    final List<Document> documents = [
      Document(id: '1', type: 'Aadhaar Card', status: 'verified'),
      Document(id: '2', type: 'PAN Card', status: 'pending'),
      Document(id: '3', type: 'Address Proof', status: 'pending'),
      Document(id: '4', type: 'Driving License', status: 'verified'),
      Document(id: '5', type: 'Bank Passbook', status: 'not_uploaded'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("DocWallet"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildSummaryCard(),
            const SizedBox(height: 20),
            _buildAddDocumentButton(context),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: documents.length,
                itemBuilder: (context, index) {
                  return _buildDocumentCard(context, documents[index]);
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.description),
            label: 'Docs',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.policy),
            label: 'Schemes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: 1, // Set to 'Docs'
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: AppColors.textSecondary,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushNamed(context, '/dashboard');
          }
        },
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              children: [
                Text("Verified Documents: ", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("3", style: TextStyle(color: AppColors.successGreen, fontWeight: FontWeight.bold)),
              ],
            ),
            Row(
              children: [
                Text("Pending: ", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("2", style: TextStyle(color: AppColors.warningYellow, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddDocumentButton(BuildContext context) {
    return OutlinedButton.icon(
      icon: const Icon(Icons.add),
      label: const Text("Add Document"),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryBlue, side: const BorderSide(color: AppColors.primaryBlue),
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: () {
        Navigator.pushNamed(context, '/add_document');
      },
    );
  }

  Widget _buildDocumentCard(BuildContext context, Document doc) {
    IconData icon;
    Color statusColor;
    String statusText;

    switch (doc.type) {
      case 'Aadhaar Card':
        icon = Icons.credit_card;
        break;
      case 'PAN Card':
        icon = Icons.article;
        break;
      default:
        icon = Icons.folder;
    }

    switch (doc.status) {
      case 'verified':
        statusColor = AppColors.successGreen;
        statusText = 'Verified ✓';
        break;
      case 'pending':
        statusColor = AppColors.warningYellow;
        statusText = 'Pending';
        break;
      default:
        statusColor = Colors.grey;
        statusText = 'Not Uploaded';
    }

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primaryBlue),
        title: Text(doc.type),
        trailing: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                statusText,
                style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
        onTap: () {
           if (doc.status != 'not_uploaded') {
            Navigator.pushNamed(context, '/document_result');
           }
        },
      ),
    );
  }
}
