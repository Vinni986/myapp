import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/screens/login_screen.dart';
import 'package:myapp/widgets/gradient_button.dart';
import 'package:myapp/utils/colors.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String? _selectedLanguageCode;

  @override
  void initState() {
    super.initState();
    // Initialize with the current locale from the provider
    _selectedLanguageCode = Provider.of<TranslationService>(context, listen: false).currentLocale.languageCode;
  }

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);

    final languages = {
      'en': tr.translate('english'),
      'hi': tr.translate('hindi'),
      'kn': tr.translate('kannada'),
    };

    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Spacer(flex: 2),
              const Icon(
                Icons.language,
                size: 80,
                color: AppColors.primaryBlue,
              ),
              const SizedBox(height: 20),
              Text(
                tr.translate('selectLanguage'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 40),
              ...languages.entries.map((entry) {
                return _buildLanguageOption(entry.value, entry.key);
              }),
              const Spacer(flex: 3),
              GradientButton(
                text: tr.translate('continue'),
                onPressed: _selectedLanguageCode == null
                    ? null
                    : () {
                        if (_selectedLanguageCode != null) {
                          Provider.of<TranslationService>(context, listen: false)
                              .setLocale(Locale(_selectedLanguageCode!));
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const LoginScreen()),
                          );
                        }
                      },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageOption(String title, String code) {
    final isSelected = _selectedLanguageCode == code;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: isSelected ? 4 : 1,
      shadowColor: isSelected ? AppColors.primaryBlue.withAlpha(128) : Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isSelected
            ? const BorderSide(color: AppColors.primaryBlue, width: 2)
            : const BorderSide(color: AppColors.border, width: 1),
      ),
      child: ListTile(
        title: Text(
          title,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? AppColors.primaryBlue : AppColors.textPrimary,
          ),
        ),
        trailing: isSelected
            ? const Icon(Icons.check_circle, color: AppColors.primaryBlue)
            : null,
        onTap: () {
          setState(() {
            _selectedLanguageCode = code;
          });
        },
      ),
    );
  }
}
