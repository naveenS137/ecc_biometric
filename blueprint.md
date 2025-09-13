# Blueprint: ECC + Biometric Login Flutter App

This document outlines the plan for creating a Flutter application with a secure login system using Elliptic Curve Cryptography (ECC) and biometric authentication.

## 1. Core Features

-   **User Registration:** Users can register with their name, triggering biometric authentication and the generation of an ECC key pair. The public key is sent to a server, and a User ID is received.
-   **User Login:** Users log in with their ID and name. The app uses biometrics to authorize the signing of a server-sent challenge with the device's private key.
-   **Secure Storage:** The ECC private key is securely stored on the device and never leaves it.
-   **Navigation:** The app will have a clear and simple navigation flow between the home, registration, login, and welcome screens.

## 2. App Flow and UI/UX

-   **Initial Screen:** Contains "Register" and "Login" buttons.
-   **Register Screen:** A form to enter a name, a "Register" button, and a back button. It will handle the biometric prompt and key pair generation.
-   **Login Screen:** A form for User ID and Name, a "Login" button, and a back button. It will handle the biometric prompt and challenge signing.
-   **Welcome Screen:** A simple screen to greet the user after a successful login.

## 3. Technical Implementation

-   **File Structure:** The `lib` folder will contain five files:
    -   `main.dart`: Main app entry point and router configuration.
    -   `initial_page.dart`: The initial screen.
    -   `register_page.dart`: The registration screen.
    -   `login_page.dart`: The login screen.
    -   `welcome_page.dart`: The post-login welcome screen.
-   **Dependencies:**
    -   `go_router`: For declarative routing and navigation.
    -   `provider`: for state management (e.g., holding user data).
    -   `local_auth`: For biometric authentication (fingerprint/face).
    -   `flutter_secure_storage`: For securely storing the ECC private key.
    -   `http`: For making requests to the backend server.
    -   `cryptography`: For ECC key generation and signing.
-   **Backend:** A mock backend will be simulated within the app for demonstration purposes, as a real backend cannot be created.

## 4. Development Plan

1.  **Initialize Project:** Set up the basic Flutter project structure.
2.  **Add Dependencies:** Add all the necessary packages to `pubspec.yaml`.
3.  **Create Files:** Create the five empty files in the `lib` directory.
4.  **Set up Routing:** Configure `go_router` in `main.dart` with routes for all screens.
5.  **Build UI Screens:** Implement the UI for each of the five screens.
6.  **Implement Registration Logic:** Wire up the registration flow, including biometrics, key generation, secure storage, and mock server interaction.
7.  **Implement Login Logic:** Wire up the login flow, including fetching a challenge, biometrics, signing, and mock server verification.
8.  **Implement State Management:** Use `provider` to manage the logged-in user's state.
9.  **Refine and Test:** Thoroughly test the entire application flow.
