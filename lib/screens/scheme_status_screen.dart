
import 'package:flutter/material.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:provider/provider.dart';

// Data model for a scheme application
class SchemeApplication {
  final String title;
  final String date;
  final SchemeStatus status;
  final Color color;

  SchemeApplication(this.title, this.date, this.status, this.color);
}

class SchemeStatusScreen extends StatefulWidget {
  const SchemeStatusScreen({super.key});

  @override
  State<SchemeStatusScreen> createState() => _SchemeStatusScreenState();
}

class _SchemeStatusScreenState extends State<SchemeStatusScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Dummy data for demonstration
  final List<SchemeApplication> _allApplications = [
    SchemeApplication("Ayushman Bharat", "15 Jan 2025", SchemeStatus.pending, Colors.orange),
    SchemeApplication("PM Suraksha Bima", "10 Jan 2025", SchemeStatus.approved, Colors.blue),
    SchemeApplication("State Gig Worker Fund", "12 Jan 2025", SchemeStatus.inReview, Colors.purple),
    SchemeApplication("Old Age Pension", "05 Jan 2025", SchemeStatus.rejected, Colors.red),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text(tr.translate('mySchemesTitle')),
        automaticallyImplyLeading: false,
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: tr.translate('all')),
            Tab(text: tr.translate('pending')),
            Tab(text: tr.translate('approved')),
            Tab(text: tr.translate('rejected')),
          ],
          labelColor: Colors.white,
          unselectedLabelColor: AppColors.textSecondary,
          indicator: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: AppColors.primaryBlue,
          ),
           isScrollable: true,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildApplicationsList(SchemeStatus.all, tr),
          _buildApplicationsList(SchemeStatus.pending, tr),
          _buildApplicationsList(SchemeStatus.approved, tr),
          _buildApplicationsList(SchemeStatus.rejected, tr),
        ],
      ),
       bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: tr.translate('navHome'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.description),
            label: tr.translate('navDocs'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.policy),
            label: tr.translate('navSchemes'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person),
            label: tr.translate('navProfile'),
          ),
        ],
        currentIndex: 2,
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: AppColors.textSecondary,
        onTap: (index) {
          if (!context.mounted) return;
          if (index == 0) {
            Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (route) => false);
          } else if (index == 1) {
            Navigator.pushNamed(context, '/doc_wallet');
          } else if (index == 3) {
            Navigator.pushNamed(context, '/profile');
          }
        },
      ),
    );
  }

  Widget _buildApplicationsList(SchemeStatus filter, TranslationService tr) {
    
    final filteredList = _allApplications.where((app) {
        if (filter == SchemeStatus.all) return true;
        if (filter == SchemeStatus.pending && (app.status == SchemeStatus.pending || app.status == SchemeStatus.inReview)) return true;
        if (filter == SchemeStatus.approved && app.status == SchemeStatus.approved) return true;
        if (filter == SchemeStatus.rejected && app.status == SchemeStatus.rejected) return true;
        return false;
    }).toList();


    if (filteredList.isEmpty) {
      return _buildEmptyState(tr);
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredList.length,
      itemBuilder: (context, index) {
        final app = filteredList[index];
        return _buildSchemeCard(app.title, app.date, app.status, app.color, tr);
      }
    );
  }



  Widget _buildSchemeCard(String title, String date, SchemeStatus status, Color color, TranslationService tr) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color.withAlpha(51), child: Icon(Icons.policy, color: color)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("${tr.translate('applied')}: $date"),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildStatusBadge(status, tr),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right),
          ],
        ),
        onTap: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => _buildDetailsBottomSheet(title, status, tr),
          );
        },
      ),
    );
  }

  Widget _buildStatusBadge(SchemeStatus status, TranslationService tr) {
    Color color;
    String text;
    switch (status) {
      case SchemeStatus.pending:
        color = Colors.orange;
        text = tr.translate('pending');
        break;
      case SchemeStatus.approved:
        color = AppColors.successGreen;
        text = tr.translate('approved');
        break;
      case SchemeStatus.inReview:
        color = Colors.blue;
        text = tr.translate('inReview');
        break;
      case SchemeStatus.rejected:
        color = Colors.red;
        text = tr.translate('rejected');
        break;
      default:
        color = Colors.grey;
        text = tr.translate('unknown');
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(25),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(text, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }

  Widget _buildEmptyState(TranslationService tr) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("🤷‍♂️", style: TextStyle(fontSize: 64)),
          const SizedBox(height: 16),
          Text(tr.translate('noApplications'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(tr.translate('applyForSchemes'), style: const TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
               DefaultTabController.of(context).animateTo(0);
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: Colors.white),
            child: Text(tr.translate('exploreSchemes')),
          )
        ],
      ),
    );
  }

  Widget _buildDetailsBottomSheet(String title, SchemeStatus status, TranslationService tr) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(children: [Text("${tr.translate('status')}: "), _buildStatusBadge(status, tr)],),
          const SizedBox(height: 16),
          const Divider(),
          Text(tr.translate('updateHistory'), style: const TextStyle(fontWeight: FontWeight.bold)),
           ListTile(leading: const Icon(Icons.check_circle, color: AppColors.successGreen), title: Text(tr.translate('applicationSubmitted')), subtitle: const Text("15 Jan 2025")),
           if (status == SchemeStatus.inReview || status == SchemeStatus.approved)
            ListTile(leading: const Icon(Icons.check_circle, color: AppColors.successGreen), title: Text(tr.translate('documentsVerified')), subtitle: const Text("16 Jan 2025")),
           if (status == SchemeStatus.approved)
             ListTile(leading: const Icon(Icons.check_circle, color: AppColors.successGreen), title: Text(tr.translate('applicationApproved')), subtitle: const Text("20 Jan 2025")),
          const SizedBox(height: 16),
          Center(
            child: TextButton(
              child: Text(tr.translate('close')),
              onPressed: () => Navigator.pop(context),
            ),
          )
        ],
      ),
    );
  }

}

enum SchemeStatus { all, pending, approved, rejected, inReview }
