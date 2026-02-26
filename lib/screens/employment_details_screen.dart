// lib/screens/employment_details_screen.dart
import 'package:flutter/material.dart';
import 'package:myapp/providers/profile_provider.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:provider/provider.dart';

class EmploymentDetailsScreen extends StatefulWidget {
  const EmploymentDetailsScreen({super.key});

  @override
  State<EmploymentDetailsScreen> createState() =>
      _EmploymentDetailsScreenState();
}

class _EmploymentDetailsScreenState extends State<EmploymentDetailsScreen> {
  String? _selectedPlatform;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final profile =
          Provider.of<ProfileProvider>(context, listen: false).profile;
      if (profile.platform != null) {
        setState(() => _selectedPlatform = profile.platform);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final profileProvider =
        Provider.of<ProfileProvider>(context, listen: false);
    final tr = Provider.of<TranslationService>(context);

    final platforms = ['Zomato', 'Swiggy', 'Blinkit', 'Zepto', 'Other'];

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.translate('employmentDetailsTitle')),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Center(
              child: Text(
                tr.translate('step2Employment'),
                style: const TextStyle(
                    color: AppColors.textSecondary, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const LinearProgressIndicator(
            value: 0.66,
            backgroundColor: AppColors.border,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryBlue),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tr.translate('profile.platform'),
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: platforms.map((platform) {
                      final isSelected = _selectedPlatform == platform;
                      return ChoiceChip(
                        label: Text(platform),
                        selected: isSelected,
                        selectedColor: AppColors.primaryBlue,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                        backgroundColor: Colors.white,
                        shape: StadiumBorder(
                          side: BorderSide(
                            color: isSelected
                                ? AppColors.primaryBlue
                                : AppColors.border,
                          ),
                        ),
                        onSelected: (selected) {
                          setState(() {
                            _selectedPlatform = platform;
                          });
                          profileProvider.updatePlatform(platform);
                          profileProvider.updateOccupation('Gig Worker');
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            if (_selectedPlatform != null) {
              Navigator.pushNamed(context, '/address_info');
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text(tr.translate('validation.selectOption'))),
              );
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryBlue,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Text(tr.translate('nextAddressInfo')),
        ),
      ),
    );
  }
}
