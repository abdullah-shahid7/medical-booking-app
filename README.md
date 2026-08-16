# 🏥 Medical Booking App

A cross-platform Flutter application for booking doctor appointments, managing patient profiles, and handling payments — built for web deployment.

---

## 📌 Overview

Medical Booking App lets patients search for doctors, book appointments, manage their profile, save payment methods, and get support — all from a single, responsive Flutter app. The app communicates with a PHP-based REST backend for authentication, doctor listings, and appointment data.

---

## 🛠️ Tools & Technologies Used

| Category | Technology |
|---|---|
| Framework | [Flutter](https://flutter.dev/) (Dart SDK ^3.11.1) |
| Language | Dart |
| State Handling | StatefulWidget / setState |
| Local Storage | [shared_preferences](https://pub.dev/packages/shared_preferences) (session), [sqflite](https://pub.dev/packages/sqflite) (local DB) |
| Networking | [http](https://pub.dev/packages/http) package (REST API calls) |
| Media | [image_picker](https://pub.dev/packages/image_picker) (profile picture upload) |
| File Paths | [path_provider](https://pub.dev/packages/path_provider) |
| Icons | [cupertino_icons](https://pub.dev/packages/cupertino_icons) |
| Linting | [flutter_lints](https://pub.dev/packages/flutter_lints) |
| Backend | PHP REST API (`devtechnical.com`) |
| Target Platform | Web (Chrome) |

---

## 📁 Project Structure

The `lib/` folder is organized by feature so related screens and logic live together:

```
lib/
├── core/               # App entry point & shared navigation
│   ├── main.dart
│   ├── main_navigation_screen.dart
│   └── bottom_bar.dart
│
├── auth/               # Authentication flow
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── register_screen.dart
│   ├── sign_up_screen.dart
│   ├── set_password_screen.dart
│   └── logout_screen.dart
│
├── home/               # Home, search & favorites
│   ├── home_screen.dart
│   ├── search_screen.dart
│   └── favorite_screen.dart
│
├── doctor/             # Doctor listing & profile
│   ├── doctor_profile_screen.dart
│   └── doctor_model.dart
│
├── appointments/        # Appointment booking flow
│   ├── appointment_screen_1.dart
│   ├── appointment_screen_2.dart
│   ├── appointment_screen_3.dart
│   ├── appointment_model.dart
│   └── appointment_repository.dart
│
├── payments/            # Payments & cards
│   ├── payment_screen.dart
│   ├── payment_method_screen.dart
│   ├── add_card_screen.dart
│   ├── saved_card_screen.dart
│   └── payment_success_screen.dart
│
├── profile/             # Profile & account settings
│   ├── profile_screen.dart
│   ├── edit_profile_screen.dart
│   ├── profile_image_picker.dart
│   ├── settings_screen.dart
│   ├── notification_settings_screen.dart
│   └── privacy_policy_screen.dart
│
├── support/             # Help center & chat support
│   ├── help_screen.dart
│   └── chat_bot_screen.dart
│
└── data/                # Shared data layer & UI kit
    ├── user_session.dart
    ├── database_helper.dart
    └── medical_ui_kit.dart
```

All files follow Dart's official `snake_case` file naming convention, while classes inside remain `PascalCase` (e.g. `login_screen.dart` → `class LoginScreen`).

---

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed and added to PATH
- Chrome browser (for web target)
- Run `flutter doctor` to confirm your environment is set up correctly

### Installation

1. Clone the repository
   ```bash
   git clone <your-repo-url>
   cd "Medical Booking app"
   ```

2. Install dependencies
   ```bash
   flutter pub get
   ```

3. Run the app in Chrome
   ```bash
   flutter run -d chrome
   ```

4. Build for production (web)
   ```bash
   flutter build web
   ```
   The output will be in `build/web/`, ready to deploy to any static hosting provider.

---

## 🔌 Backend

This app talks to a PHP REST API for:
- User signup / login (`insertsignup.php`, `login.php`)
- Fetching/updating profile (`getprofile.php`)
- Fetching doctors (`getdoctor.php`)

> ⚠️ Backend endpoints are currently pointed at a development server. Update the base URL in the relevant screens under `lib/auth/`, `lib/doctor/`, and `lib/profile/` before deploying to production.

---

## 🧪 Testing

Run the widget tests with:
```bash
flutter test
```

---

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

## 📧 Contact

**Contributor:** Abdullah Shahid
**Email:** abdullah.shahid.tech1@gmail.com

Feel free to reach out for questions, collaboration, or feedback.

---

## 📄 License

This project currently has no license specified. Add a `LICENSE` file if you intend to open-source this project.
