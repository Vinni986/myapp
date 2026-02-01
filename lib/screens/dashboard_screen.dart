import 'package:flutter/material.dart';
import 'package:myapp/providers/profile_provider.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:myapp/widgets/quick_action_card.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);
    final profileProvider = Provider.of<ProfileProvider>(context);
    final userName = (profileProvider.profile.fullName?.isNotEmpty ?? false)
        ? profileProvider.profile.fullName!
        : tr.translate('rajeshKumar'); // Using 'rajeshKumar' as a placeholder for a default name

    const double profileCompletionPercentage = 0.74; // Hardcoded for now as per instructions

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Blue header background with rounded bottom corners
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 250, // Adjust height as needed
              decoration: const BoxDecoration(
                color: AppColors.primaryBlue,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Top bar: Hello, Rajesh and Profile Icon
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${tr.translate('homeGreeting')}, $userName",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/profile'); // Navigate to profile screen
                        },
                        icon: const Icon(
                          Icons.person_outline,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Profile Completion Card
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 0),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2), // Slightly transparent white for the card
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tr.translate('profile_completion', args: {'percentage': (profileCompletionPercentage * 100).toInt().toString()}),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: LinearProgressIndicator(
                                value: profileCompletionPercentage,
                                backgroundColor: Colors.white.withOpacity(0.4),
                                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.progressIndicatorColor), // Changed to AppColors.progressIndicatorColor
                                minHeight: 8,
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              '${(profileCompletionPercentage * 100).toInt()}%',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/profile_builder'); // Assuming a route for profile completion
                          },
                          child: Text(
                            tr.translate('complete_profile_button'),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),

                  // GETTING STARTED Section
                  Text(
                    tr.translate('getting_started_section'),
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildGettingStartedItem(
                    context,
                    tr,
                    1,
                    tr.translate('verify_documents'),
                    Icons.description_outlined,
                    () { Navigator.pushNamed(context, '/doc_wallet'); },
                  ),
                  _buildGettingStartedItem(
                    context,
                    tr,
                    2,
                    tr.translate('check_eligible_schemes'),
                    Icons.search,
                    () { Navigator.pushNamed(context, '/eligibility_check'); },
                  ),
                  _buildGettingStartedItem(
                    context,
                    tr,
                    3,
                    tr.translate('apply_for_benefits'),
                    Icons.check_circle_outline,
                    () { Navigator.pushNamed(context, '/scheme_status'); },
                  ),
                  _buildGettingStartedItem(
                    context,
                    tr,
                    4,
                    tr.translate('financial_support_loans_insurance'),
                    Icons.account_balance_wallet_outlined,
                    () { Navigator.pushNamed(context, '/financial_services'); },
                  ),
                  const SizedBox(height: 30),

                  // QUICK ACTIONS Section
                  Text(
                    tr.translate('quick_actions_section'),
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      QuickActionCard(
                        icon: Icons.description_outlined,
                        label: tr.translate('my_docs_button'),
                        onTap: () {
                          Navigator.pushNamed(context, '/doc_wallet');
                        },
                      ),
                      QuickActionCard(
                        icon: Icons.verified_user_outlined,
                        label: tr.translate('eligibility_button'),
                        onTap: () {
                          Navigator.pushNamed(context, '/eligibility_check');
                        },
                      ),
                      QuickActionCard(
                        icon: Icons.check_circle_outline,
                        label: tr.translate('enroll_button'),
                        onTap: () {
                          Navigator.pushNamed(context, '/scheme_status'); // Or a specific enrollment flow
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 20), // Spacer for bottom navigation bar
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined), // Changed to outlined for matching image style
            label: tr.translate('bottom_nav_home_new'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.description_outlined), // Changed to outlined for matching image style
            label: tr.translate('bottom_nav_docs_new'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.shield_outlined), // Changed to outlined for matching image style
            label: tr.translate('bottom_nav_schemes_new'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline), // Changed to outlined for matching image style
            label: tr.translate('bottom_nav_profile_new'),
          ),
        ],
        currentIndex: 0,
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: AppColors.textSecondary,
        onTap: (index) {
          switch (index) {
            case 0:
            // Already on dashboard
              break;
            case 1:
              Navigator.pushNamed(context, '/doc_wallet');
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

  Widget _buildGettingStartedItem(
      BuildContext context,
      TranslationService tr,
      int number,
      String text,
      IconData icon,
      VoidCallback onTap,
      ) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      elevation: 0, // No shadow for cleaner look
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: AppColors.lightBlue, // Using the new AppColors.lightBlue
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    number.toString(),
                    style: const TextStyle(
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  text,
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Icon(
                icon,
                color: AppColors.primaryBlue,
                size: 20,
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.arrow_forward_ios,
                color: AppColors.textSecondary,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}