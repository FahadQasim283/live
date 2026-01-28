# Live

**Live** is a modern Flutter application designed for users to connect, stream, and share moments in an engaging and interactive way. This app features a sleek and dynamic interface, making signing up and logging in smooth for all users.

## Key Features

- **Splash Screen with Animation:**  
  On launch, users are greeted with an attractive splash screen featuring animated transitions, a gradient background, and a prominent app logo and tagline: "Connect, Stream, Share".

- **Authentication (Login/Signup):**  
  The main entry to the app offers a tabbed interface for Login and Sign Up:
  - **Login:**
    - Email and password authentication
    - Password visibility toggle
    - "Forgot Password" prompt with dialog and simulated reset routine
    - Google and Facebook social login buttons
  - **Sign Up:**
    - Registration with full name, email, password, and confirmation
    - Password strength and match validation
    - Social signup with Google and Facebook
  - Modern, gradient-styled buttons and form fields for a polished experience
  - Built-in form validation and user feedback with snackbars and dialogs

- **Routing & Navigation:**
  - Uses GoRouter for robust navigation
  - Structure ready for multi-screen flow
  - Splash navigates to authentication, which on success will move to the main app (home) screen

- **Custom Theming:**  
  - Defined color palette with gradients and effects
  - Custom typography and material design styling throughout the app

- **Responsive UI:**  
  - Layouts with safe area integration
  - Enhanced visuals including background images, gradient overlays, and shadow effects

## Directory Structure

- `lib/main.dart`: App entrypoint, launching the `Live` widget 
- `lib/app.dart`: Sets up theme, routing, and Material design for the app
- `lib/presentation/`: Main presentation layer
  - `login_screen.dart`: Handles sign-in and sign-up flow with all related UI elements and logic
  - `splash_screen.dart`: Animated splash page UI and navigation logic
  - `screens/`: Stub for more app screens (e.g., home, profile, etc.)
- `lib/core/`: Core utilities and constants (colors, routes, services, models, etc.)

## Getting Started

To get your own version of the app running:

1. Install [Flutter](https://flutter.dev/docs/get-started/install)
2. Run `flutter pub get`
3. Add your own assets and complete backend or service integration as needed
4. Run the app with `flutter run`

## Planned Extensions

- Fully functional user authentication and persistent sessions
- Livestreaming and content sharing features
- Profile management, notifications, and user settings
- Enhanced social integration

## Credits

This app uses Flutter, GoRouter, and modern Dart best practices for cross-platform mobile development.

---

*Connect, Stream, and Share with Live!*
