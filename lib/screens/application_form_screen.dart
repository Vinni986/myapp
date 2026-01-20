
import 'package:flutter/material.dart';
import 'package:myapp/utils/colors.dart';

class ApplicationFormScreen extends StatefulWidget {
  const ApplicationFormScreen({super.key});

  @override
  _ApplicationFormScreenState createState() => _ApplicationFormScreenState();
}

class _ApplicationFormScreenState extends State<ApplicationFormScreen> {
  bool _declarationChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Application Form"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primaryBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Text(
                    "✨ Form auto-filled from your profile",
                    style: TextStyle(
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildPrefilledField("Name", "Rajesh Kumar"),
            _buildPrefilledField("Date of Birth", "02/05/1993"),
            _buildPrefilledField("Gender", "Male"),
            _buildPrefilledField("Mobile", "+91 9876543210"),
            _buildPrefilledField("Address", "123, Main Street, Bangalore"),
            _buildPrefilledField("Aadhaar", "XXXX XXXX 1234"),
            const SizedBox(height: 24),
            const Text(
              "Additional Documents",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "All required documents attached",
              style: TextStyle(color: AppColors.successGreen),
            ),
            const ListTile(leading: Icon(Icons.check, color: AppColors.successGreen), title: Text("Aadhaar Card")),
            const ListTile(leading: Icon(Icons.check, color: AppColors.successGreen), title: Text("Address Proof")),
            const SizedBox(height: 24),
            CheckboxListTile(
              title: const Text(
                  "I declare that all information provided is true and correct"),
              value: _declarationChecked,
              onChanged: (value) {
                setState(() {
                  _declarationChecked = value!;
                });
              },
              controlAffinity: ListTileControlAffinity.leading,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: _declarationChecked
              ? () {
                  Navigator.pushNamed(context, '/e_sign');
                }
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryBlue,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text("Proceed to eSign"),
        ),
      ),
    );
  }

  Widget _buildPrefilledField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        initialValue: value,
        enabled: false,
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: const Icon(Icons.check_circle, color: AppColors.successGreen),
        ),
      ),
    );
  }
}
