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
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          children: [
            // ===== TOP BLUE HEADER CARD =====
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              decoration: const BoxDecoration(
                color: AppColors.primaryBlue,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back + Title
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        tr.translate('docWalletTitle'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Stats Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      _StatItem(title: "Verified Documents", count: "2"),
                      _StatItem(title: "Pending", count: "2"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ===== ADD DOCUMENT BUTTON =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text(
                    "Add Document",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ===== DOCUMENT LIST =====
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: const [
                  _DocumentTile(
                    title: "Aadhaar Card",
                    isVerified: true,
                  ),
                  _DocumentTile(
                    title: "PAN Card",
                    isVerified: false,
                  ),
                  _DocumentTile(
                    title: "Address Proof",
                    isVerified: false,
                  ),
                  _DocumentTile(
                    title: "Driving License",
                    isVerified: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // ===== BOTTOM NAVIGATION =====
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: AppColors.textSecondary,
        items: [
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
        onTap: (index) {
          if (!context.mounted) return;
          switch (index) {
            case 0:
              Navigator.pushNamedAndRemoveUntil(
                  context, '/dashboard', (route) => false);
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

// =============================
// STAT ITEM WIDGET
// =============================
class _StatItem extends StatelessWidget {
  final String title;
  final String count;

  const _StatItem({
    required this.title,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}

// =============================
// DOCUMENT TILE WIDGET
// =============================
class _DocumentTile extends StatelessWidget {
  final String title;
  final bool isVerified;

  const _DocumentTile({
    required this.title,
    required this.isVerified,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 5,
            spreadRadius: 2,
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.description, color: Colors.blue),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Icon(
                      isVerified ? Icons.check_circle : Icons.access_time,
                      size: 16,
                      color: isVerified ? Colors.green : Colors.orange,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      isVerified ? "Verified" : "Pending",
                      style: TextStyle(
                        color: isVerified ? Colors.green : Colors.orange,
                      ),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
