
import 'package:flutter/material.dart';
import 'package:myapp/utils/colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 24.0),
              child: Column(
                children: [
                  _buildSectionCard(
                    context,
                    title: "Profile",
                    items: [
                      _buildProfileRow(context, "Personal Details", '/profile_builder'),
                      _buildProfileRow(context, "Work Details", '/employment_details'),
                      _buildProfileRow(context, "Address", '/address_info'),
                    ],
                  ),
                  _buildSectionCard(
                    context,
                    title: "Documents",
                    items: [
                      _buildProfileRow(context, "My Documents", '/doc_wallet'),
                      _buildProfileRow(context, "DigiLocker", '/digilocker'),
                    ],
                  ),
                  _buildSectionCard(
                    context,
                    title: "Privacy",
                    items: [
                      _buildProfileRow(context, "Consent Settings", '/consent_dashboard'),
                      _buildProfileRow(context, "Language", '/language'),
                    ],
                  ),
                  _buildSectionCard(
                    context,
                    title: "Account",
                    items: [
                      _buildActionRow(context, "Help & Support", () {
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Coming soon!")));
                      }),
                      _buildActionRow(context, "About App", () => _showAboutDialog(context)),
                      _buildActionRow(context, "Logout", () => _showLogoutDialog(context), isDestructive: true),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text("Version 1.0.0",
                      style: TextStyle(color: AppColors.textSecondary)),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.description), label: 'Docs'),
          BottomNavigationBarItem(icon: Icon(Icons.policy), label: 'Schemes'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: 3,
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: AppColors.textSecondary,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (route) => false);
          } else if (index == 1) {
            Navigator.pushNamed(context, '/doc_wallet');
          } else if (index == 2) {
            Navigator.pushNamed(context, '/scheme_status');
          }
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: 180,
      child: Stack(
        children: [
          ClipPath(
            clipper: CurvedHeaderClipper(),
            child: Container(
              color: AppColors.primaryBlue,
              height: 150,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                      radius: 38, 
                      // Placeholder for user image
                      child: Icon(Icons.person, size: 50, color: AppColors.textSecondary)),
                ),
                const SizedBox(height: 8),
                const Text("Rajesh Kumar", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const Text("+91 9876543210", style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(BuildContext context, {required String title, required List<Widget> items}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
              const SizedBox(height: 8),
              ...items,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileRow(BuildContext context, String title, String routeName) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
      onTap: () => Navigator.pushNamed(context, routeName),
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _buildActionRow(BuildContext context, String title, VoidCallback onTap, {bool isDestructive = false}) {
     return ListTile(
      title: Text(title, style: TextStyle(color: isDestructive ? Colors.red : AppColors.textPrimary)),
      trailing: Icon(isDestructive ? Icons.logout : Icons.chevron_right, color: isDestructive ? Colors.red : AppColors.textSecondary),
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
    );
  }


  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("About Kamai Kavach"),
        content: const Text("Version 1.0.0\n\nYour all-in-one platform for government schemes and financial support."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
            },
            child: const Text("Logout", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class CurvedHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 30);
    path.quadraticBezierTo(size.width / 2, size.height + 30, size.width, size.height - 30);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
