// lib/screens/eligibility_check_screen.dart
import 'package:flutter/material.dart';
import 'package:myapp/providers/profile_provider.dart';
import 'package:myapp/services/scheme_service.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:provider/provider.dart';

class EligibilityCheckScreen extends StatefulWidget {
  const EligibilityCheckScreen({super.key});

  @override
  State<EligibilityCheckScreen> createState() => _EligibilityCheckScreenState();
}

class _EligibilityCheckScreenState extends State<EligibilityCheckScreen> {
  final _formKey = GlobalKey<FormState>();
  final _ageController = TextEditingController();
  final _incomeController = TextEditingController();
  final _stateController = TextEditingController();
  final _occupationController = TextEditingController();

  String? _selectedGender;
  bool _isLoading = false;
  bool _prefilledFromProfile = false;

  // Store raw gender values for n8n
  final List<Map<String, String>> _genderOptions = [
    {'display': 'Male', 'value': 'Male'},
    {'display': 'Female', 'value': 'Female'},
    {'display': 'Other', 'value': 'Other'},
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _prefillFromProfile();
    });
  }

  void _prefillFromProfile() {
    final profileProvider =
        Provider.of<ProfileProvider>(context, listen: false);
    final profile = profileProvider.profile;

    bool anyPrefilled = false;

    setState(() {
      if (profile.age != null && profile.age! > 0) {
        _ageController.text = profile.age.toString();
        anyPrefilled = true;
      }

      if (profile.gender != null && profile.gender!.isNotEmpty) {
        _selectedGender = profile.gender;
        anyPrefilled = true;
      }

      if (profile.income != null && profile.income! > 0) {
        _incomeController.text = profile.income.toString();
        anyPrefilled = true;
      }

      if (profile.state != null && profile.state!.isNotEmpty) {
        _stateController.text = profile.state!;
        anyPrefilled = true;
      }

      if (profile.occupation != null && profile.occupation!.isNotEmpty) {
        _occupationController.text = profile.occupation!;
        anyPrefilled = true;
      }

      _prefilledFromProfile = anyPrefilled;
    });
  }

  @override
  void dispose() {
    _ageController.dispose();
    _incomeController.dispose();
    _stateController.dispose();
    _occupationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.translate('screen.eligibilityCheck')),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  tr.translate('eligibility.title'),
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                // ═══════════════════════════════════════
                // PRE-FILLED BANNER
                // ═══════════════════════════════════════
                if (_prefilledFromProfile)
                  Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.green.shade200),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle,
                            color: Colors.green.shade600, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            tr.translate('eligibility.prefilledMessage'),
                            style: TextStyle(
                              color: Colors.green.shade800,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                // ═══════════════════════════════════════
                // AGE FIELD
                // ═══════════════════════════════════════
                _buildTextFormField(
                  controller: _ageController,
                  label: tr.translate('profile.age'),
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

                // ═══════════════════════════════════════
                // GENDER DROPDOWN
                // ═══════════════════════════════════════
                DropdownButtonFormField<String>(
                  value: _selectedGender,
                  decoration: InputDecoration(
                    labelText: tr.translate('profile.gender'),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                  ),
                  items: _genderOptions.map((option) {
                    return DropdownMenuItem<String>(
                      value: option['value'],
                      child: Text(option['display']!),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() => _selectedGender = value);
                  },
                  validator: (value) {
                    if (value == null) {
                      return tr.translate('validation.selectOption');
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // ═══════════════════════════════════════
                // INCOME FIELD
                // ═══════════════════════════════════════
                _buildTextFormField(
                  controller: _incomeController,
                  label: tr.translate('profile.income'),
                  keyboardType: TextInputType.number,
                  prefixText: '₹',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return tr.translate('validation.required');
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // ═══════════════════════════════════════
                // STATE FIELD
                // ═══════════════════════════════════════
                _buildTextFormField(
                  controller: _stateController,
                  label: tr.translate('profile.state'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return tr.translate('validation.required');
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // ═══════════════════════════════════════
                // OCCUPATION FIELD
                // ═══════════════════════════════════════
                _buildTextFormField(
                  controller: _occupationController,
                  label: tr.translate('profile.occupation'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return tr.translate('validation.required');
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 32),

                // ═══════════════════════════════════════
                // CHECK ELIGIBILITY BUTTON
                // ═══════════════════════════════════════
                ElevatedButton(
                  onPressed: _isLoading ? null : _checkEligibility,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: _isLoading
                      ? const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 12),
                            Text('Checking...',
                                style: TextStyle(color: Colors.white)),
                          ],
                        )
                      : Text(tr.translate('button.checkEligibility')),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextFormField({
    required TextEditingController controller,
    required String label,
    TextInputType keyboardType = TextInputType.text,
    String? prefixText,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixText: prefixText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primaryBlue),
        ),
      ),
      validator: validator,
    );
  }

  // ═══════════════════════════════════════════
  // n8n ELIGIBILITY CHECK
  // ═══════════════════════════════════════════
  void _checkEligibility() async {
    final tr = Provider.of<TranslationService>(context, listen: false);

    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final profileProvider =
        Provider.of<ProfileProvider>(context, listen: false);

    // Sync form data back to provider (in case user edited)
    profileProvider.updateAge(int.parse(_ageController.text));
    profileProvider.updateGender(_selectedGender!);
    profileProvider.updateIncome(int.parse(_incomeController.text));
    profileProvider.updateState(_stateController.text);
    profileProvider.updateOccupation(_occupationController.text);

    try {
      // This calls your n8n webhook
      final results =
          await SchemeService.checkEligibility(profileProvider.profile);

      if (mounted) {
        setState(() => _isLoading = false);
        Navigator.pushNamed(
          context,
          '/eligibility_results',
          arguments: results,
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
                Text("${tr.translate('validation.error')}: ${e.toString()}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
