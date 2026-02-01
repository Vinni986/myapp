
# Kamai Kavach Blueprint

## Overview

Kamai Kavach is a Flutter application designed to be a digital shield for gig economy workers in India. It provides a centralized platform for workers to manage their documents, discover relevant government and private sector services, check their eligibility for schemes, and build a professional profile to unlock new opportunities.

## Style, Design, and Features

### Version 1.0 (Initial)

*   **Target Audience**: Gig economy workers in India (e.g., delivery drivers, domestic workers, construction laborers).
*   **Core Value**: Empowering workers by providing easy access to financial, social, and professional resources.
*   **Key Features**:
    *   **Multi-language Support**: The app is designed to be accessible to a diverse, multilingual user base, starting with English, Hindi and Kannada.
    *   **Authentication**: Simple and secure mobile number-based authentication using OTP.
    *   **Profile Builder**: A step-by-step guided process for users to create a comprehensive professional profile, including personal, employment, and address information.
    *   **Document Wallet**: A secure digital vault for users to upload, store, and manage critical documents like identity cards, licenses, and certificates.
    *   **Service Discovery**: A curated list of government (G2C) and private (B2C) services and schemes relevant to gig workers.
    *   **Eligibility Checker**: An intelligent tool that uses profile data to determine user eligibility for various schemes.

*   **Design Principles**:
    *   **Modern & Clean UI**: A visually appealing and intuitive interface that follows Material Design principles.
    *   **Bold & Vibrant Aesthetics**: Use of a primary blue color, modern iconography, and clear typography to create an energetic and trustworthy feel.
    *   **Accessibility (A11Y)**: High-contrast text, large touch targets, and clear labeling to ensure the app is usable by people with varying abilities.
    *   **Card-based Layout**: Information is presented in clean, well-spaced cards with subtle drop shadows to create a sense of depth and organization.

### Architecture

*   **State Management**: `provider` is used for app-wide state management (e.g., theme, locale) and for managing the state of specific features like the profile builder.
*   **Routing**: Named routes are used for navigation, providing a clear and maintainable structure.
*   **Services**: A `TranslationService` is used to handle all internationalization (i18n) and localization (l10n) logic, loading translations from `.arb` files.
*   **Project Structure**: The code is organized by feature (e.g., `screens`, `providers`, `services`) to promote scalability and maintainability.

---

## Current Task: Dashboard Refinement and Localization

**Goal**: Resolve UI issues on the dashboard, implement full localization for all supported languages, and ensure the app is stable and error-free.

**Plan & Steps Executed**:

1.  **Diagnose and Fix Dashboard UI**:
    *   Identified that the `DashboardScreen` was not using the correct localization keys and had placeholder content.
    *   Updated the widget to use the `TranslationService` for all text, ensuring it displays correctly in the selected language.
    *   Replaced placeholder widgets with `QuickActionCard` widgets for a consistent and functional UI.

2.  **Implement Full Localization**:
    *   Discovered that the English, Hindi, and Kannada translation files were missing several keys required for the dashboard and bottom navigation.
    *   Systematically added all missing keys and their appropriate translations to `app_en.arb`, `app_hi.arb`, and `app_kn.arb`.
    *   Personalized the dashboard greeting to include the user's name.

3.  **Implement Mock Profile Data**:
    *   Recognized that the app was using mock data, but the `ProfileProvider` was not initialized with any.
    *   Modified the `ProfileProvider` and `UserProfile` model to include a `fullName` field with a default value ("Rajesh Kumar"). This ensures the dashboard always displays a name.

4.  **Resolve Null-Safety Error**:
    *   After making changes, `flutter analyze` detected a critical null-safety error in the `DashboardScreen`. The code was attempting to access a property on a potentially `null` `fullName`.
    *   Corrected the error by adding a null check (`?.`) and a fallback value, ensuring the code is robust and safe.

5.  **Final Verification**:
    *   Ran `flutter analyze` one final time to confirm that all issues were resolved and no new warnings were introduced. The analysis passed with "No issues found!".

**Current Status**: The application is stable. The dashboard is now visually correct, fully localized for English, Hindi, and Kannada, and free of any known errors. The project is in a healthy state for further development.
