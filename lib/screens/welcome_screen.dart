import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);
    return Scaffold(
      body: Stack(
        children: [
          // Background Image with Blue Overlay
          Positioned.fill(
            child: Image.network(
              'https://picsum.photos/id/237/200/300', // Placeholder image for bicycle
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              color: AppColors.primaryBlue.withOpacity(0.8), // Blue overlay
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                width: MediaQuery.of(context).size.width * 0.85, // Adjust width as needed
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue, // Solid blue background for the main content card
                  borderRadius: BorderRadius.circular(20), // Rounded corners
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min, // Wrap content height
                    children: [
                      // Shield Icon
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 0), // No border, solid white circle
                        ),
                        child: const Icon(
                          Icons.security, // Using a standard security icon as a shield
                          color: AppColors.primaryBlue,
                          size: 40,
                        ),
                      ),
                      const SizedBox(height: 30),
                      // Title
                      Text(
                        tr.translate('welcome_title'),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Subtitle
                      Text(
                        tr.translate('welcome_subtitle'),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 30),
                      // Description
                      Text(
                        tr.translate('welcome_description'),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 50),
                      // Get Started Button
                      ElevatedButton(
                        onPressed: () {
                          // Navigate to the next screen, e.g., language selection
                          Navigator.pushNamed(context, '/language');
                        },
                        style: ElevatedButton.styleFrom(
                          foregroundColor: AppColors.primaryBlue, backgroundColor: Colors.white, // Text color
                          padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 5,
                        ),
                        child: Text(
                          tr.translate('get_started_button'),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}