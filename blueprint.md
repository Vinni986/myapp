# Kamai Kavach App Blueprint

## Overview

"Kamai Kavach" is a Flutter application designed for gig workers in India. It provides a digital shield, helping them manage documents, check eligibility for government schemes, and access financial support. The app will be multilingual and easy to use.

## Style, Design, and Features

### Version 1.0 (Initial)

*   **Theme**: Modern, clean design using a defined color palette.
    *   **Primary Color**: Blue (`#3B82F6`)
    *   **Accent Colors**: Green, Yellow, Red for success, warning, and error states.
    *   **Typography**: Clear and legible fonts.
*   **State Management**: `provider` for managing application state.
*   **Local Storage**: `shared_preferences` for storing user preferences like language.
*   **Onboarding Flow**:
    1.  **Welcome Screen**: Visually appealing entry point with the app's logo and tagline.
    2.  **Language Selection**: Allows users to choose their preferred language from a list of 5 options.
    3.  **Authentication**: Mobile number based OTP login.
*   **Core Features (Dashboard)**:
    *   **Profile Completion**: A visual indicator to encourage users to complete their profiles.
    *   **Quick Actions**: Grid of cards for key features:
        *   My Documents
        *   Check Eligibility
        *   My Schemes
        *   Financial Support
    *   **Bottom Navigation**: Easy access to different sections of the app (Home, Docs, Schemes, Profile).

### Version 1.1 (Document Management)

*   **DocWalletScreen**: Displays a summary and list of user documents.
*   **AddDocumentScreen**: Allows users to add new documents via upload or DigiLocker.
*   **DigiLockerScreen**: Simulates connecting to DigiLocker.
*   **DocumentCaptureScreen**: Provides a camera interface for document scanning.
*   **DocumentResultScreen**: Shows extracted document information for user verification.

## Current Plan

### Phase 3: Profile Building & Scheme Enrollment

1.  **Models**:
    *   Create a `Scheme` model (`lib/models/scheme.dart`) with properties like `id`, `name`, `ministry`, `description`, `benefits`, `eligibility`, `isEligible`, and `iconColor`.
    *   Create an `Application` model (`lib/models/application.dart`) with properties like `id`, `schemeId`, `schemeName`, `status`, `appliedAt`, and `applicationNumber`.
2.  **Profile Building Screens**:
    *   **ProfileBuilderScreen**: A 3-step process to collect user's personal, employment, and address information.
    *   **EmploymentDetailsScreen**: Step 2 of the profile builder.
    *   **AddressInfoScreen**: Step 3 of the profile builder.
3.  **Scheme Enrollment Screens**:
    *   **EligibilityCheckScreen**: Initiates the process of checking for eligible government schemes based on the user's profile.
    *   **EligibilityResultsScreen**: Displays a list of eligible and non-eligible schemes.
    *   **SchemeDetailsScreen**: Shows detailed information about a specific scheme, including benefits and required documents.
    *   **ApplicationFormScreen**: A pre-filled form for applying to a scheme.
    *   **ESignScreen**: A placeholder screen for a future e-signature integration.
4.  **Navigation**:
    *   Add new routes for all the new screens in `main.dart`.
    *   Update the "Check Eligibility" card on the `DashboardScreen` to navigate to the `EligibilityCheckScreen`.
    *   Update the "Profile Completion" card on the `DashboardScreen` to navigate to the `ProfileBuilderScreen`.
