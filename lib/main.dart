
import 'package:flutter/material.dart';
import 'package:myapp/providers/language_provider.dart';
import 'package:myapp/screens/add_document_screen.dart';
import 'package:myapp/screens/address_info_screen.dart';
import 'package:myapp/screens/application_form_screen.dart';
import 'package:myapp/screens/consent_dashboard_screen.dart';
import 'package:myapp/screens/dashboard_screen.dart';
import 'package:myapp/screens/digilocker_screen.dart';
import 'package:myapp/screens/doc_wallet_screen.dart';
import 'package:myapp/screens/document_capture_screen.dart';
import 'package:myapp/screens/document_result_screen.dart';
import 'package:myapp/screens/e_sign_screen.dart';
import 'package:myapp/screens/eligibility_check_screen.dart';
import 'package:myapp/screens/eligibility_results_screen.dart';
import 'package:myapp/screens/employment_details_screen.dart';
import 'package:myapp/screens/enrollment_success_screen.dart';
import 'package:myapp/screens/financial_services_screen.dart';
import 'package:myapp/screens/language_screen.dart';
import 'package:myapp/screens/login_screen.dart';
import 'package:myapp/screens/otp_screen.dart';
import 'package:myapp/screens/profile_builder_screen.dart';
import 'package:myapp/screens/profile_screen.dart';
import 'package:myapp/screens/scheme_details_screen.dart';
import 'package:myapp/screens/scheme_status_screen.dart';
import 'package:myapp/screens/welcome_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => LanguageProvider(),
      child: MaterialApp(
        title: 'Kamai Kavach',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const WelcomeScreen(),
          '/language': (context) => const LanguageScreen(),
          '/login': (context) => const LoginScreen(),
          '/otp': (context) => const OTPScreen(),
          '/dashboard': (context) => const DashboardScreen(),
          '/doc_wallet': (context) => const DocWalletScreen(),
          '/add_document': (context) => const AddDocumentScreen(),
          '/digilocker': (context) => const DigiLockerScreen(),
          '/document_capture': (context) => const DocumentCaptureScreen(),
          '/document_result': (context) => const DocumentResultScreen(),
          '/profile_builder': (context) => const ProfileBuilderScreen(),
          '/employment_details': (context) => const EmploymentDetailsScreen(),
          '/address_info': (context) => const AddressInfoScreen(),
          '/eligibility_check': (context) => const EligibilityCheckScreen(),
          '/eligibility_results': (context) => const EligibilityResultsScreen(),
          '/scheme_details': (context) => const SchemeDetailsScreen(),
          '/application_form': (context) => const ApplicationFormScreen(),
          '/e_sign': (context) => const ESignScreen(),
          '/enrollment_success': (context) => const EnrollmentSuccessScreen(),
          '/financial_services': (context) => const FinancialServicesScreen(),
          '/consent_dashboard': (context) => const ConsentDashboardScreen(),
          '/scheme_status': (context) => const SchemeStatusScreen(),
          '/profile': (context) => const ProfileScreen(),
        },
      ),
    );
  }
}
