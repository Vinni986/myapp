// lib/screens/profile_builder_screen.dart
import 'package:flutter/material.dart';
import 'package:myapp/providers/profile_provider.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:provider/provider.dart';

class ProfileBuilderScreen extends StatefulWidget {
  const ProfileBuilderScreen({super.key});

  @override
  State<ProfileBuilderScreen> createState() => _ProfileBuilderScreenState();
}

class _ProfileBuilderScreenState extends State<ProfileBuilderScreen> {
  final _formKey = GlobalKey<FormState>();
  final _ageController = TextEditingController();
  final _incomeController = TextEditingController();
  String? _selectedGender;

  @override
  void initState() {
    super.initState();
    // Pre-fill if data already exists in provider
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final profile =
          Provider.of<ProfileProvider>(context, listen: false).profile;
      if (profile.age != null && profile.age! > 0) {
        _ageController.text = profile.age.toString();
      }
      if (profile.income != null && profile.income! > 0) {
        _incomeController.text = profile.income.toString();
      }
      if (profile.gender != null) {
        setState(() => _selectedGender = profile.gender);
      }
    });
  }

  @override
  void dispose() {
    _ageController.dispose();
    _incomeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profileProvider =
        Provider.of<ProfileProvider>(context, listen: false);
    final tr = Provider.of<TranslationService>(context);

    // Gender options with their translation keys and raw values
    final genderOptions = [
      {'key': 'male', 'value': 'Male'},
      {'key': 'female', 'value': 'Female'},
      {'key': 'other', 'value': 'Other'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.translate('profileBuilderTitle')),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Center(
              child: Text(
                tr.translate('step1Personal'),
                style: const TextStyle(
                    color: AppColors.textSecondary, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            const LinearProgressIndicator(
              value: 0.33,
              backgroundColor: AppColors.border,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryBlue),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr.translate('personalInformationTitle'),
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 24),

                    // Age
                    TextFormField(
                      controller: _ageController,
                      decoration: InputDecoration(
                        labelText: tr.translate('profile.age'),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return tr.translate('validation.required');
                        }
                        final age = int.tryParse(value);
                        if (age == null || age <= 0 || age > 150) {
                          return tr.translate('validation.required');
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Gender
                    Text(tr.translate('profile.gender'),
                        style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8.0,
                      children: genderOptions.map((option) {
                        final displayText = tr.translate(option['key']!);
                        final rawValue = option['value']!;
                        return ChoiceChip(
                          label: Text(displayText),
                          selected: _selectedGender == rawValue,
                          selectedColor: AppColors.primaryBlue,
                          labelStyle: TextStyle(
                            color: _selectedGender == rawValue
                                ? Colors.white
                                : Colors.black,
                          ),
                          onSelected: (selected) {
                            setState(() {
                              _selectedGender = rawValue;
                            });
                            // Save immediately to provider
                            profileProvider.updateGender(rawValue);
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),

                    // Income
                    TextFormField(
                      controller: _incomeController,
                      decoration: InputDecoration(
                        labelText: tr.translate('profile.income'),
                        prefixText: '₹',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return tr.translate('validation.required');
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate() && _selectedGender != null) {
              // Save all data to provider before navigating
              profileProvider.updateAge(int.parse(_ageController.text));
              profileProvider.updateGender(_selectedGender!);
              profileProvider.updateIncome(int.parse(_incomeController.text));

              Navigator.pushNamed(context, '/employment_details');
            } else if (_selectedGender == null) {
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
          child: Text(tr.translate('nextEmploymentDetails')),
        ),
      ),
    );
  }
}
