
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
  final List<String> _genders = ['Male', 'Female', 'Other'];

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
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),
                _buildTextFormField(
                  controller: _ageController,
                  label: tr.translate('profile.age'),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return tr.translate('validation.required');
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                _buildDropdown(
                  initialValue: _selectedGender,
                  label: tr.translate('profile.gender'),
                  items: _genders,
                  onChanged: (value) {
                    setState(() {
                      _selectedGender = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return tr.translate('validation.selectOption');
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                _buildTextFormField(
                  controller: _incomeController,
                  label: tr.translate('profile.income'),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return tr.translate('validation.required');
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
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
                ElevatedButton(
                  onPressed: _checkEligibility,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(tr.translate('button.checkEligibility')),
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
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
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

  Widget _buildDropdown<T>({
    T? initialValue,
    required String label,
    required List<T> items,
    required ValueChanged<T?> onChanged,
    String? Function(T?)? validator,
  }) {
    return DropdownButtonFormField<T>(
      initialValue: initialValue,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
      ),
      items: items.map((T item) {
        return DropdownMenuItem<T>(
          value: item,
          child: Text(item.toString()),
        );
      }).toList(),
      onChanged: onChanged,
      validator: validator,
    );
  }

  void _checkEligibility() async {
    final tr = Provider.of<TranslationService>(context, listen: false);
    if (_formKey.currentState!.validate()) {
      final profileProvider = Provider.of<ProfileProvider>(context, listen: false);

      // Update provider with form data
      profileProvider.updateAge(int.parse(_ageController.text));
      profileProvider.updateGender(_selectedGender!);
      profileProvider.updateIncome(int.parse(_incomeController.text));
      profileProvider.updateState(_stateController.text);
      profileProvider.updateOccupation(_occupationController.text);

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      );

      try {
        final results = await SchemeService.checkEligibility(profileProvider.profile);
        if (mounted) {
          Navigator.pop(context); // Close loading dialog
          Navigator.pushNamed(
            context,
            '/eligibility_results',
            arguments: results,
          );
        }
      } catch (e) {
        if (mounted) {
          Navigator.pop(context); // Close loading dialog
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("${tr.translate('validation.error')}: ${e.toString()}")),
          );
        }
      }
    }
  }
}
