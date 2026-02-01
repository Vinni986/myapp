
import 'package:flutter/material.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:provider/provider.dart';

class DocWalletScreen extends StatelessWidget {
  const DocWalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.translate('docWalletTitle')),
        backgroundColor: AppColors.primaryBlue,
      ),
      body: Center(
        child: Text(tr.translate('docWalletPlaceholder')),
      ),
       bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: tr.translate('bottomNavHome'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.description),
            label: tr.translate('bottomNavDocs'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.policy),
            label: tr.translate('bottomNavSchemes'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person),
            label: tr.translate('bottomNavProfile'),
          ),
        ],
        currentIndex: 1,
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: AppColors.textSecondary,
        onTap: (index) {
          if (!context.mounted) return;
          switch (index) {
            case 0:
              Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (route) => false);
              break;
            case 1:
              // Already on this screen
              break;
            case 2:
              Navigator.pushNamed(context, '/scheme_status');
              break;
            case 3:
              Navigator.pushNamed(context, '/profile');
              break;
          }
        },
      ),
    );
  }
}
