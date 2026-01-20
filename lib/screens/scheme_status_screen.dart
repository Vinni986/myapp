
import 'package:flutter/material.dart';
import 'package:myapp/utils/colors.dart';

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
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Schemes"),
        automaticallyImplyLeading: false,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: "All"),
            Tab(text: "Pending"),
            Tab(text: "Approved"),
            Tab(text: "Rejected"),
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
          _buildApplicationsList(SchemeStatus.all),
          _buildApplicationsList(SchemeStatus.pending),
          _buildApplicationsList(SchemeStatus.approved),
          _buildApplicationsList(SchemeStatus.rejected),
        ],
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
        currentIndex: 2,
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: AppColors.textSecondary,
        onTap: (index) {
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

  Widget _buildApplicationsList(SchemeStatus filter) {
    
    final filteredList = _allApplications.where((app) {
        if (filter == SchemeStatus.all) return true;
        if (filter == SchemeStatus.pending && (app.status == SchemeStatus.pending || app.status == SchemeStatus.inReview)) return true;
        if (filter == SchemeStatus.approved && app.status == SchemeStatus.approved) return true;
        if (filter == SchemeStatus.rejected && app.status == SchemeStatus.rejected) return true;
        return false;
    }).toList();


    if (filteredList.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredList.length,
      itemBuilder: (context, index) {
        final app = filteredList[index];
        return _buildSchemeCard(app.title, app.date, app.status, app.color);
      }
    );
  }



  Widget _buildSchemeCard(String title, String date, SchemeStatus status, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color.withOpacity(0.2), child: Icon(Icons.policy, color: color)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Applied: $date"),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildStatusBadge(status),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right),
          ],
        ),
        onTap: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => _buildDetailsBottomSheet(title, status),
          );
        },
      ),
    );
  }

  Widget _buildStatusBadge(SchemeStatus status) {
    Color color;
    String text;
    switch (status) {
      case SchemeStatus.pending:
        color = Colors.orange;
        text = "Pending";
        break;
      case SchemeStatus.approved:
        color = AppColors.successGreen;
        text = "Approved";
        break;
      case SchemeStatus.inReview:
        color = Colors.blue;
        text = "In Review";
        break;
      case SchemeStatus.rejected:
        color = Colors.red;
        text = "Rejected";
        break;
      default:
        color = Colors.grey;
        text = "Unknown";
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(text, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("🤷‍♂️", style: TextStyle(fontSize: 64)),
          const SizedBox(height: 16),
          const Text("No applications in this category", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Text("Apply for schemes to see them here", style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
               DefaultTabController.of(context)?.animateTo(0);
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: Colors.white),
            child: const Text("Explore Schemes"),
          )
        ],
      ),
    );
  }

  Widget _buildDetailsBottomSheet(String title, SchemeStatus status) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(children: [const Text("Status: "), _buildStatusBadge(status)],),
          const SizedBox(height: 16),
          const Divider(),
          const Text("Update History", style: TextStyle(fontWeight: FontWeight.bold)),
           const ListTile(leading: Icon(Icons.check_circle, color: AppColors.successGreen), title: Text("Application Submitted"), subtitle: Text("15 Jan 2025")),
           if (status == SchemeStatus.inReview || status == SchemeStatus.approved)
            const ListTile(leading: Icon(Icons.check_circle, color: AppColors.successGreen), title: Text("Documents Verified"), subtitle: Text("16 Jan 2025")),
           if (status == SchemeStatus.approved)
             const ListTile(leading: Icon(Icons.check_circle, color: AppColors.successGreen), title: Text("Application Approved"), subtitle: Text("20 Jan 2025")),
          const SizedBox(height: 16),
          Center(
            child: TextButton(
              child: const Text("Close"),
              onPressed: () => Navigator.pop(context),
            ),
          )
        ],
      ),
    );
  }

}

enum SchemeStatus { all, pending, approved, rejected, inReview }
