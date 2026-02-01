
import 'package:flutter/material.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(tr.translate('navProfile')),
        backgroundColor: AppColors.background,
        elevation: 0,
        titleTextStyle: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 30),
            _buildProfileMenuList(context, tr),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return const Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundImage: NetworkImage('https://images.unsplash.com/photo-1527980965255-d3b416303d12?q=80&w=2080&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'), 
        ),
        SizedBox(height: 16),
        Text(
          "Rajesh Kumar",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 4),
        Text(
          "rajesh.kumar@example.com",
          style: TextStyle(
            fontSize: 16,
            color: AppColors.textSecondary,
          ),
        ),
        SizedBox(height: 4),
        Text(
          "+91 98765 43210",
          style: TextStyle(
            fontSize: 16,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildProfileMenuList(BuildContext context, TranslationService tr) {
    return Column(
      children: [
        _buildProfileMenuItem(
          context,
          icon: Icons.person_outline,
          title: tr.translate('personalInformationTitle'),
          onTap: () {
            Navigator.pushNamed(context, '/personal_info');
          },
        ),
        _buildProfileMenuItem(
          context,
          icon: Icons.folder_shared_outlined,
          title: tr.translate('myDocumentsTitle'),
          onTap: () {
            Navigator.pushNamed(context, '/doc_wallet');
          },
        ),
        _buildProfileMenuItem(
          context,
          icon: Icons.settings_outlined,
          title: tr.translate('settingsTitle'),
          onTap: () {
            // Navigate to settings screen
          },
        ),
        _buildProfileMenuItem(
          context,
          icon: Icons.help_outline,
          title: tr.translate('helpAndSupportTitle'),
          onTap: () {
            // Navigate to help screen
          },
        ),
        const Divider(height: 40, thickness: 1, color: AppColors.border),
        _buildProfileMenuItem(
          context,
          icon: Icons.logout,
          title: tr.translate('logoutButton'),
          textColor: Colors.red,
          onTap: () {
            // Handle logout
          },
        ),
      ],
    );
  }

  Widget _buildProfileMenuItem(BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? textColor,
  }) {
    return ListTile(
      leading: Icon(icon, color: textColor ?? AppColors.textPrimary),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: textColor ?? AppColors.textPrimary,
        ),
      ),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
      onTap: onTap,
    );
  }
}
