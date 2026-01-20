
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:myapp/utils/colors.dart';

class DigiLockerScreen extends StatefulWidget {
  const DigiLockerScreen({super.key});

  @override
  State<DigiLockerScreen> createState() => _DigiLockerScreenState();
}

class _DigiLockerScreenState extends State<DigiLockerScreen> {
  bool _isLoading = false;

  void _onProceed() {
    setState(() {
      _isLoading = true;
    });
    Timer(const Duration(seconds: 2), () {
      Navigator.popUntil(context, ModalRoute.withName('/doc_wallet'));

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Successfully connected to DigiLocker!"),
          backgroundColor: AppColors.successGreen,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Connect DigiLocker"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.shield, size: 80, color: AppColors.primaryBlue),
            const SizedBox(height: 20),
            const Text(
              "Login to DigiLocker",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Securely fetch your government documents",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryBlue, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16)),
              child: const Text("Login with Aadhaar"),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(foregroundColor: AppColors.primaryBlue, side: const BorderSide(color: AppColors.primaryBlue), padding: const EdgeInsets.symmetric(vertical: 16)),
              child: const Text("Login with Username"),
            ),
            const Spacer(),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.shield, color: AppColors.successGreen, size: 16),
                SizedBox(width: 8),
                Text("Secure & Government Verified", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 4),
            const Text(
              "Your data is encrypted",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isLoading ? null : _onProceed,
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryBlue, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16)),
              child: _isLoading
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3,))
                  : const Text("Proceed"),
            ),
          ],
        ),
      ),
    );
  }
}
