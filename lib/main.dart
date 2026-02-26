import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:myapp/providers/profile_provider.dart';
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
import 'package:myapp/screens/personal_info_screen.dart';
import 'package:myapp/screens/profile_builder_screen.dart';
import 'package:myapp/screens/profile_screen.dart';
import 'package:myapp/screens/scheme_details_screen.dart';
import 'package:myapp/screens/scheme_status_screen.dart';
import 'package:myapp/screens/welcome_screen.dart';
import 'package:myapp/services/deep_link_service.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final translationService = TranslationService();
  await translationService.initialize();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
        ChangeNotifierProvider.value(value: translationService),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();
    _initDeepLinks();
  }

  void _initDeepLinks() {
    DeepLinkService.init(
      onLoginSuccess: (params) {
        debugPrint('DigiLocker LOGIN SUCCESS!');

        final context = _navigatorKey.currentContext;
        if (context != null) {
          final profileProvider =
              Provider.of<ProfileProvider>(context, listen: false);
          profileProvider.updateFromDigiLocker(params);
        }

        _navigatorKey.currentState?.pushNamedAndRemoveUntil(
          '/dashboard',
          (route) => false,
        );

        final ctx = _navigatorKey.currentContext;
        if (ctx != null) {
          ScaffoldMessenger.of(ctx).showSnackBar(
            SnackBar(
              content: Text(
                'Welcome ${params['name'] != null ? Uri.decodeComponent(params['name']!) : ''}!',
              ),
              backgroundColor: Colors.green,
            ),
          );
        }
      },
      onLoginError: (error, message) {
        debugPrint('DigiLocker LOGIN ERROR: $error - $message');

        final ctx = _navigatorKey.currentContext;
        if (ctx != null) {
          ScaffoldMessenger.of(ctx).showSnackBar(
            SnackBar(
              content: Text('Login failed: $message'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
    );
  }

  @override
  void dispose() {
    DeepLinkService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TranslationService>(
      builder: (context, translationService, child) {
        if (!translationService.isInitialized) {
          return const MaterialApp(
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }

        return MaterialApp(
          title: translationService.translate('appName'),
          navigatorKey: _navigatorKey,
          theme: ThemeData(
            primarySwatch: Colors.blue,
            visualDensity: VisualDensity.adaptivePlatformDensity,
          ),
          locale: translationService.currentLocale,
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('en', ''),
            Locale('hi', ''),
            Locale('kn', ''),
          ],
          initialRoute: '/',
          routes: {
            '/': (context) => const WelcomeScreen(),
            '/language': (context) => const LanguageScreen(),
            '/login': (context) => const LoginScreen(),
            '/dashboard': (context) => const DashboardScreen(),
            '/add_document': (context) => const AddDocumentScreen(),
            '/digilocker': (context) => const DigiLockerScreen(),
            '/document_capture': (context) => const DocumentCaptureScreen(),
            '/document_result': (context) => const DocumentResultScreen(),
            '/profile_builder': (context) => const ProfileBuilderScreen(),
            '/employment_details': (context) => const EmploymentDetailsScreen(),
            '/address_info': (context) => const AddressInfoScreen(),
            '/eligibility_check': (context) => const EligibilityCheckScreen(),
            '/eligibility_results': (context) =>
                const EligibilityResultsScreen(),
            '/scheme_details': (context) => const SchemeDetailsScreen(),
            '/application_form': (context) => const ApplicationFormScreen(),
            '/e_sign': (context) => const ESignScreen(),
            '/enrollment_success': (context) => const EnrollmentSuccessScreen(),
            '/financial_services': (context) => const FinancialServicesScreen(),
            '/consent_dashboard': (context) => const ConsentDashboardScreen(),
            '/scheme_status': (context) => const SchemeStatusScreen(),
            '/doc_wallet': (context) => const DocWalletScreen(),
            '/profile': (context) => const ProfileScreen(),
            '/personal_info': (context) => const PersonalInfoScreen(),
          },
        );
      },
    );
  }
}
