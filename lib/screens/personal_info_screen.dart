
import 'package:flutter/material.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:provider/provider.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  bool _isEditing = false;

  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    // Initialize controllers with current user data (mock data for now)
    _nameController = TextEditingController(text: "Rajesh Kumar");
    _emailController = TextEditingController(text: "rajesh.kumar@example.com");
    _phoneController = TextEditingController(text: "+91 98765 43210");
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    setState(() {
      if (_isEditing) {
        // Here you would typically save the data
        // For now, we just exit edit mode
      }
      _isEditing = !_isEditing;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(tr.translate('personalInformationTitle')),
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.save_alt_outlined : Icons.edit_outlined),
            tooltip: _isEditing ? tr.translate('save') : tr.translate('edit'),
            onPressed: _toggleEdit,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            _buildInfoRow(
              tr.translate('name'),
              _nameController,
            ),
            const Divider(color: AppColors.border),
            _buildInfoRow(
              tr.translate('email'),
              _emailController,
            ),
            const Divider(color: AppColors.border),
            _buildInfoRow(
              tr.translate('phone'),
              _phoneController,
            ),
            const Divider(color: AppColors.border),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 16,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: _isEditing
                ? TextFormField(
                    controller: controller,
                    decoration: const InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.all(8),
                      border: OutlineInputBorder(),
                    ),
                  )
                : Text(
                    controller.text,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppColors.textPrimary,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
