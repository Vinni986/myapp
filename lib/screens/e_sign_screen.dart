
import 'package:flutter/material.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

class ESignScreen extends StatefulWidget {
  const ESignScreen({super.key});

  @override
  State<ESignScreen> createState() => _ESignScreenState();
}

class _ESignScreenState extends State<ESignScreen> {
  bool _otpSent = false;
  final TextEditingController _otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.translate('eSign.title')),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            const Icon(Icons.shield, color: AppColors.primaryBlue, size: 60),
            const SizedBox(height: 16),
            Text(
              tr.translate('eSign.verifyIdentity'),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              tr.translate('eSign.otpInfo'),
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 32),
            TextFormField(
              initialValue: "XXXX XXXX 1234",
              enabled: false,
              decoration: InputDecoration(
                labelText: tr.translate('eSign.aadhaarNumber'),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            if (!_otpSent)
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _otpSent = true;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(tr.translate('eSign.sendOtp')),
              ),
            if (_otpSent) ...[
              Center(
                child: Text(
                  tr.translate('eSign.otpSentTo'),
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
              ),
              const SizedBox(height: 16),
              Pinput(
                length: 6,
                controller: _otpController,
                defaultPinTheme: PinTheme(
                  width: 56,
                  height: 56,
                  textStyle: const TextStyle(
                      fontSize: 20,
                      color: Color.fromRGBO(30, 60, 87, 1),
                      fontWeight: FontWeight.w600),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  tr.translate('eSign.demoOtp'),
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text(tr.translate('eSign.resendOtp')),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (_otpController.text == "123456") {
                    if (!context.mounted) return;
                    Navigator.pushNamedAndRemoveUntil(
                        context, '/enrollment_success', (route) => false);
                  } else {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(tr.translate('eSign.invalidOtp')),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.successGreen,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(tr.translate('eSign.verifyAndSign')),
              ),
            ],
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.lock, size: 16, color: AppColors.textSecondary),
                const SizedBox(width: 8),
                Text(
                  tr.translate('eSign.securedBy'),
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
