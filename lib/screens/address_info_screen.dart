
import 'package:flutter/material.dart';
import 'package:myapp/providers/profile_provider.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:provider/provider.dart';

class AddressInfoScreen extends StatefulWidget {
  const AddressInfoScreen({super.key});

  @override
  State<AddressInfoScreen> createState() => _AddressInfoScreenState();
}

class _AddressInfoScreenState extends State<AddressInfoScreen> {
  String? _selectedState;
  final Map<String, String> _states = {
    'KA': 'Karnataka',
    'MH': 'Maharashtra',
    'DL': 'Delhi',
    'TN': 'Tamil Nadu',
    'UP': 'Uttar Pradesh',
    'RJ': 'Rajasthan',
    'GJ': 'Gujarat',
    'WB': 'West Bengal',
  };

  @override
  Widget build(BuildContext context) {
    final profileProvider = Provider.of<ProfileProvider>(context, listen: false);
    final tr = Provider.of<TranslationService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.translate('addressInfoTitle')),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Center(
              child: Text(
                "Step 3/3",
                style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const LinearProgressIndicator(
            value: 1.0,
            backgroundColor: AppColors.border,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryBlue),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(labelText: tr.translate('state')),
                    initialValue: _selectedState,
                    items: _states.entries.map((entry) {
                      return DropdownMenuItem<String>(
                        value: entry.key,
                        child: Text(entry.value),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedState = value;
                      });
                      if (value != null) {
                        profileProvider.updateState(value);
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    decoration: InputDecoration(labelText: tr.translate('city')),
                    onChanged: (value) => profileProvider.updateCity(value),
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
            Navigator.pushNamed(context, '/eligibility_check');
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryBlue,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Text(tr.translate('checkEligibilityButton')),
        ),
      ),
    );
  }
}
