
import 'package:flutter/material.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:provider/provider.dart';

class SchemeStatusScreen extends StatelessWidget {
  const SchemeStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context, listen: false);
    final applications = _getDummyApplications();

    return Scaffold(
      backgroundColor: Colors.grey[50], 
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF1E40AF), 
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          tr.translate('mySchemeApplications_title'),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF1E40AF), 
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(
              tr.translate('mySchemeApplications_totalApplications').replaceAll('{count}', applications.length.toString()),
              style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 16),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: applications.length,
              itemBuilder: (context, index) {
                return _buildSchemeCard(context, applications[index], tr);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () { 
                Navigator.pushNamed(context, '/eligibility_check');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E40AF), 
                minimumSize: const Size(double.infinity, 50), 
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                tr.translate('mySchemeApplications_applyForMore'),
                style: const TextStyle(fontSize: 16, color: Colors.white), 
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSchemeCard(BuildContext context, SchemeApplication application, TranslationService tr) {
    return Card(
      elevation: 4, 
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(application.icon, color: application.iconColor, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        application.title,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E3A8A)), 
                      ),
                      Text(
                        tr.translate('mySchemeApplications_applicationNumber').replaceAll('{number}', application.id),
                        style: const TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ],
                  ),
                ),
                _buildStatusChip(application.status, tr),
              ],
            ),
            const SizedBox(height: 16),
            _buildStatusMessageBox(application, tr),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12), 
                  side: BorderSide(color: Colors.grey.shade300),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  tr.translate('mySchemeApplications_viewDetails'),
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade700, fontWeight: FontWeight.w600), 
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(SchemeStatus status, TranslationService tr) {
    final statusMap = {
      SchemeStatus.pending: {'text': tr.translate('pending'), 'color': Colors.orange},
      SchemeStatus.approved: {'text': tr.translate('approved'), 'color': Colors.green},
      SchemeStatus.inReview: {'text': tr.translate('inReview'), 'color': Colors.blue},
    };
    final currentStatus = statusMap[status]!;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: (currentStatus['color'] as Color).withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        currentStatus['text'] as String,
        style: TextStyle(color: currentStatus['color'] as Color, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildStatusMessageBox(SchemeApplication application, TranslationService tr) {
    final Map<SchemeStatus, Map<String, dynamic>> statusInfo = {
      SchemeStatus.pending: {
        'title': tr.translate('mySchemeApplications_status_pending_title'),
        'subtitle': tr.translate('mySchemeApplications_status_pending_subtitle'),
        'color': Colors.amber.shade100,
        'textColor': Colors.amber.shade800
      },
      SchemeStatus.approved: {
        'title': tr.translate('mySchemeApplications_status_approved_title'),
        'subtitle': tr.translate('mySchemeApplications_status_approved_subtitle'),
        'color': Colors.green.shade100,
        'textColor': Colors.green.shade800
      },
      SchemeStatus.inReview: {
        'title': tr.translate('mySchemeApplications_status_inReview_title'),
        'subtitle': tr.translate('mySchemeApplications_status_inReview_subtitle'),
        'color': Colors.blue.shade100,
        'textColor': Colors.blue.shade800
      }
    };

    final info = statusInfo[application.status]!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: info['color'],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            info['title']!,
            style: TextStyle(fontWeight: FontWeight.bold, color: info['textColor']!),
          ),
          const SizedBox(height: 4),
          Text(
            info['subtitle']!,
            style: TextStyle(color: info['textColor']!),
          ),
        ],
      ),
    );
  }

  
  List<SchemeApplication> _getDummyApplications() {
    return [
      SchemeApplication(
        title: 'Ayushman Bharat',
        id: '00000000001',
        status: SchemeStatus.pending,
        icon: Icons.hourglass_empty_rounded,
        iconColor: Colors.orange,
      ),
      SchemeApplication(
        title: 'PM Suraksha Bima',
        id: '00000000002',
        status: SchemeStatus.approved,
        icon: Icons.check_circle_outline_rounded,
        iconColor: Colors.green,
      ),
      SchemeApplication(
        title: 'State Gig Worker Fund',
        id: '00000000003',
        status: SchemeStatus.inReview,
        icon: Icons.info_outline_rounded,
        iconColor: Colors.blue,
      ),
    ];
  }
}

enum SchemeStatus { pending, approved, inReview }

class SchemeApplication {
  final String title;
  final String id;
  final SchemeStatus status;
  final IconData icon;
  final Color iconColor;

  SchemeApplication({
    required this.title,
    required this.id,
    required this.status,
    required this.icon,
    required this.iconColor,
  });
}
