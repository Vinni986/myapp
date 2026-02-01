import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Kamai Kavach'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Your Digital Shield for Gig Work'**
  String get appTagline;

  /// No description provided for @languageScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred language'**
  String get languageScreenTitle;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @authGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get authGetStarted;

  /// No description provided for @authPhoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your mobile number'**
  String get authPhoneTitle;

  /// No description provided for @authPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'10-digit mobile number'**
  String get authPhoneHint;

  /// No description provided for @authSendOtp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get authSendOtp;

  /// No description provided for @authOtpTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP'**
  String get authOtpTitle;

  /// No description provided for @authOtpSentTo.
  ///
  /// In en, this message translates to:
  /// **'We have sent an OTP to your mobile number'**
  String get authOtpSentTo;

  /// No description provided for @authOtpResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP in'**
  String get authOtpResendIn;

  /// No description provided for @authOtpResend.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get authOtpResend;

  /// No description provided for @authOtpDemo.
  ///
  /// In en, this message translates to:
  /// **'For demo purposes, use OTP: 123456'**
  String get authOtpDemo;

  /// No description provided for @authVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get authVerify;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navServices.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get navServices;

  /// No description provided for @navDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get navDocuments;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome, Rajesh!'**
  String get dashboardTitle;

  /// No description provided for @servicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get servicesTitle;

  /// No description provided for @documentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documentsTitle;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @serviceG2CTitle.
  ///
  /// In en, this message translates to:
  /// **'Government Services'**
  String get serviceG2CTitle;

  /// No description provided for @serviceG2CSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find and apply for government schemes'**
  String get serviceG2CSubtitle;

  /// No description provided for @serviceB2CTitle.
  ///
  /// In en, this message translates to:
  /// **'Private Services'**
  String get serviceB2CTitle;

  /// No description provided for @serviceB2CSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Discover opportunities from private companies'**
  String get serviceB2CSubtitle;

  /// No description provided for @addDocumentTitle.
  ///
  /// In en, this message translates to:
  /// **'Add New Document'**
  String get addDocumentTitle;

  /// No description provided for @addDocumentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Securely upload and store your documents'**
  String get addDocumentSubtitle;

  /// No description provided for @digilockerButton.
  ///
  /// In en, this message translates to:
  /// **'Connect with DigiLocker'**
  String get digilockerButton;

  /// No description provided for @uploadButton.
  ///
  /// In en, this message translates to:
  /// **'Upload from device'**
  String get uploadButton;

  /// No description provided for @docWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'My Documents'**
  String get docWalletTitle;

  /// No description provided for @docWalletSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your uploaded documents'**
  String get docWalletSubtitle;

  /// No description provided for @profileBuilderTitle.
  ///
  /// In en, this message translates to:
  /// **'Complete Your Profile'**
  String get profileBuilderTitle;

  /// No description provided for @completeProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Complete Profile'**
  String get completeProfileTitle;

  /// No description provided for @personalInformationTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personalInformationTitle;

  /// No description provided for @employmentDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Employment Details'**
  String get employmentDetailsTitle;

  /// No description provided for @addressInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Address Information'**
  String get addressInfoTitle;

  /// No description provided for @profileAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get profileAge;

  /// No description provided for @profileGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get profileGender;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @profileIncome.
  ///
  /// In en, this message translates to:
  /// **'Annual Income'**
  String get profileIncome;

  /// No description provided for @nextEmploymentDetails.
  ///
  /// In en, this message translates to:
  /// **'Next: Employment Details'**
  String get nextEmploymentDetails;

  /// No description provided for @occupation.
  ///
  /// In en, this message translates to:
  /// **'Occupation'**
  String get occupation;

  /// No description provided for @education.
  ///
  /// In en, this message translates to:
  /// **'Highest Education'**
  String get education;

  /// No description provided for @employmentStatus.
  ///
  /// In en, this message translates to:
  /// **'Employment Status'**
  String get employmentStatus;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @addressLine1.
  ///
  /// In en, this message translates to:
  /// **'Address Line 1'**
  String get addressLine1;

  /// No description provided for @addressLine2.
  ///
  /// In en, this message translates to:
  /// **'Address Line 2'**
  String get addressLine2;

  /// No description provided for @pincode.
  ///
  /// In en, this message translates to:
  /// **'Pincode'**
  String get pincode;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get state;

  /// No description provided for @eligibilityCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Check Your Eligibility'**
  String get eligibilityCheckTitle;

  /// No description provided for @checkEligibilityButton.
  ///
  /// In en, this message translates to:
  /// **'Check Eligibility'**
  String get checkEligibilityButton;

  /// No description provided for @eligibilityResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Eligibility Results'**
  String get eligibilityResultsTitle;

  /// No description provided for @eligibleSchemes.
  ///
  /// In en, this message translates to:
  /// **'Eligible Schemes'**
  String get eligibleSchemes;

  /// No description provided for @notEligibleSchemes.
  ///
  /// In en, this message translates to:
  /// **'Not Eligible for any Schemes'**
  String get notEligibleSchemes;

  /// No description provided for @myDocumentsTitle.
  ///
  /// In en, this message translates to:
  /// **'My Documents'**
  String get myDocumentsTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @helpAndSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpAndSupportTitle;

  /// No description provided for @logoutButton.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logoutButton;

  /// No description provided for @employmentStatusEmployed.
  ///
  /// In en, this message translates to:
  /// **'Employed'**
  String get employmentStatusEmployed;

  /// No description provided for @employmentStatusUnemployed.
  ///
  /// In en, this message translates to:
  /// **'Unemployed'**
  String get employmentStatusUnemployed;

  /// No description provided for @employmentStatusSelfEmployed.
  ///
  /// In en, this message translates to:
  /// **'Self-Employed'**
  String get employmentStatusSelfEmployed;

  /// No description provided for @employmentStatusStudent.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get employmentStatusStudent;

  /// No description provided for @educationPrimary.
  ///
  /// In en, this message translates to:
  /// **'Primary School'**
  String get educationPrimary;

  /// No description provided for @educationSecondary.
  ///
  /// In en, this message translates to:
  /// **'High School'**
  String get educationSecondary;

  /// No description provided for @educationGraduate.
  ///
  /// In en, this message translates to:
  /// **'Graduate'**
  String get educationGraduate;

  /// No description provided for @educationPostGraduate.
  ///
  /// In en, this message translates to:
  /// **'Post-Graduate'**
  String get educationPostGraduate;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
