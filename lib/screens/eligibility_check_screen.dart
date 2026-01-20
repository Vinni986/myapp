
import 'package:flutter/material.dart';
import 'package:myapp/utils/colors.dart';

class EligibilityCheckScreen extends StatelessWidget {
  const EligibilityCheckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Check Eligibility"),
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
            const Spacer(),
            const Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: AppColors.primaryBlue,
                child: Icon(Icons.search, size: 40, color: Colors.white),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "Find Schemes You Qualify For",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Based on your profile & documents, we'll find all government schemes you're eligible for",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
            ),
            const SizedBox(height: 32),
            _buildWhatWeCheckCard(),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                // Show loading spinner for 3 seconds
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (BuildContext context) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  },
                );
                Future.delayed(const Duration(seconds: 3), () {
                  Navigator.pop(context); // Close the loading dialog
                  Navigator.pushNamed(context, '/eligibility_results');
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Start Eligibility Check"),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildWhatWeCheckCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "What We Check",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildChecklistItem("Your personal details"),
            _buildChecklistItem("Income information"),
            _buildChecklistItem("Employment status"),
            _buildChecklistItem("Verified documents"),
            _buildChecklistItem("Location & state schemes"),
          ],
        ),
      ),
    );
  }

  Widget _buildChecklistItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          const Icon(Icons.check, color: AppColors.successGreen, size: 20),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
