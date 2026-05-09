# AetherTask — Premium Task Manager

A luxury dark-mode Flutter task manager application built with Firebase, featuring AI-powered task prioritization, motivational quotes, and a premium "Atmospheric Depth" design system.

**Built by G.Vishal — Full-Stack AI Web & Mobile Developer**

---

## ✨ Features

### Core Functionality
- **User Authentication** — Sign Up, Login, and Logout via Firebase Authentication (Email/Password)
- **Task Management** — Full CRUD operations (Add, Edit, Delete, Mark Complete) powered by Cloud Firestore
- **Motivational Quotes** — Live quotes fetched from the [ZenQuotes API](https://zenquotes.io/api/random) with pull-to-refresh
- **AI Priority Coach** — Intelligent task prioritization powered by Groq LLaMA 3.1, analyzing task titles, descriptions, priority levels, due dates, and status to provide structured recommendations

### Premium Design
- **Atmospheric Depth UI** — Dark theme with copper and violet accents, glassmorphic cards, and subtle gradients
- **Cinematic Animations** — Staggered entrance animations, shimmer effects, and micro-interactions across all screens using `flutter_animate`
- **Responsive Layout** — Optimized for all Android screen sizes

### Screens
| Screen | Description |
|---|---|
| Splash | Animated logo with pulsing glow effect |
| Onboarding | 3-page guided introduction with staggered animations |
| Login / Sign Up | Firebase Auth with form validation and animated hero sections |
| Dashboard | Task overview with progress ring, quote card, filter chips, and AI coach |
| Add Task | Create tasks with title, description, date picker, and priority selector |
| Edit Task | Modify existing tasks with status updates |
| Task Detail | Full task view with priority badges and action buttons |
| Profile | User settings and logout |

---

## 🛠️ Tech Stack

| Category | Technology |
|---|---|
| Framework | Flutter 3.24+ / Dart 3.11+ |
| Authentication | Firebase Authentication |
| Database | Cloud Firestore |
| State Management | Provider |
| Navigation | GoRouter |
| REST API | ZenQuotes API (motivational quotes) |
| AI Integration | Groq API (LLaMA 3.1-8b-instant) |
| Animations | flutter_animate |
| Typography | Google Fonts (Inter) |
| HTTP Client | http package |
| Date Formatting | intl |

---

## 📁 Folder Structure

```
lib/
├── main.dart                  # App entry point, Provider setup, MaterialApp
├── constants.dart             # API keys and app constants
├── router.dart                # GoRouter navigation configuration
│
├── models/
│   ├── task_model.dart        # Task data model with Firestore serialization
│   ├── quote_model.dart       # Quote data model for REST API
│   └── ai_prioritization_model.dart  # AI response data model
│
├── screens/
│   ├── splash_screen.dart     # Animated splash with auth state check
│   ├── onboarding_screen.dart # 3-page onboarding flow
│   ├── auth/
│   │   ├── login_screen.dart  # Email/password login
│   │   └── signup_screen.dart # User registration
│   ├── home/
│   │   └── home_screen.dart   # Dashboard with tasks, quotes, AI coach
│   ├── tasks/
│   │   ├── add_task_screen.dart    # Create new task
│   │   ├── edit_task_screen.dart   # Edit existing task
│   │   └── task_detail_screen.dart # Task detail view
│   └── profile/
│       └── profile_screen.dart     # User profile & settings
│
├── services/
│   ├── auth_service.dart      # Firebase Auth wrapper
│   ├── task_service.dart      # Firestore CRUD operations
│   ├── quote_service.dart     # ZenQuotes REST API client
│   └── ai_service.dart        # Groq AI integration
│
├── widgets/
│   ├── aether_button.dart     # Custom branded button
│   ├── aether_text_field.dart # Custom branded text field
│   ├── task_card.dart         # Task list item with animations
│   ├── quote_card.dart        # Motivational quote display
│   ├── progress_ring.dart     # Circular completion indicator
│   ├── status_chip.dart       # Priority/status badges
│   ├── empty_state.dart       # Empty task list placeholder
│   └── loading_shimmer.dart   # Loading skeleton animation
│
└── theme/
    ├── app_colors.dart        # Complete color system
    └── app_theme.dart         # ThemeData configuration
```

---

## 🚀 Setup Instructions

### Prerequisites
- **Flutter** 3.24+ installed ([Install Flutter](https://docs.flutter.dev/get-started/install))
- **Android Studio** or **VS Code** with Flutter extension
- **Firebase** account ([console.firebase.google.com](https://console.firebase.google.com))
- **Groq** API key (optional, for AI features — [console.groq.com](https://console.groq.com))

### Step-by-Step Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/VishalGastu30/AetherTask.git
   cd AetherTask/aether_task
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   - Create a new Firebase project at [console.firebase.google.com](https://console.firebase.google.com)
   - Enable **Email/Password** authentication in Authentication → Sign-in method
   - Create a **Cloud Firestore** database (start in test mode)
   - Register an Android app with package name: `com.aethertask.aether_task`
   - Download `google-services.json` and place it in `android/app/`
   - Run:
     ```bash
     flutterfire configure --project=YOUR_PROJECT_ID
     ```

4. **Configure API Keys**
   
   Edit `lib/constants.dart` and set your Groq API key:
   ```dart
   class AppConstants {
     static const String groqApiKey = 'YOUR_GROQ_API_KEY';
   }
   ```
   > **Note:** The AI Priority Coach feature requires a valid Groq API key. The app works fully without it — the AI feature will simply show an error state.

5. **Run the app**
   ```bash
   flutter run
   ```

---

## 📱 How to Use

1. **Create an Account** — Open the app, tap "Sign Up", enter your email and password
2. **Add Tasks** — Tap the floating `+` button on the dashboard to create a new task with title, description, date, and priority level
3. **Manage Tasks** — Tap a task to view details, edit, or delete it. Tap the circle checkbox to mark it complete
4. **AI Priority Coach** — Tap the "AI Priority Coach" button on the dashboard to get AI-powered task prioritization analysis
5. **Motivational Quotes** — A fresh quote appears on the dashboard. Tap the refresh icon to load a new one
6. **Track Progress** — The progress ring on the dashboard shows your completion percentage at a glance

---

## 🔨 Build Release APK

```bash
flutter build apk --release
```

The signed APK will be generated at:
```
build/app/outputs/flutter-apk/app-release.apk
```

---

## 📦 Dependencies

```yaml
# Core
flutter_sdk
firebase_core: ^4.7.0
firebase_auth: ^6.4.0
cloud_firestore: ^6.3.0

# State & Navigation
provider: ^6.1.5+1
go_router: ^17.2.3

# Networking
http: ^1.6.0

# UI & Animations
flutter_animate: ^4.5.2
google_fonts: ^8.1.0
shimmer: ^3.0.0
intl: ^0.20.2

# Storage
shared_preferences: ^2.5.5
```

---

## 📋 Assignment Checklist

| Requirement | Status |
|---|---|
| Flutter & Dart | ✅ |
| Firebase Authentication (Sign Up, Login, Logout) | ✅ |
| Cloud Firestore CRUD (Add, Edit, Delete, Complete) | ✅ |
| Task fields: Title, Description, Date, Status | ✅ |
| REST API Integration (Quotes) | ✅ |
| Clean & Responsive UI | ✅ |
| Proper Navigation | ✅ |
| Form Validation | ✅ |
| Loading Indicators | ✅ |
| Error Handling | ✅ |
| Reusable Widgets | ✅ |
| Clean Folder Structure | ✅ |
| Android Support | ✅ |
| GitHub Repository | ✅ |
| APK File | ✅ |
| README.md | ✅ |

---

## 📄 License

This project was built as part of a Flutter Development Internship Assignment.

**© 2026 G.Vishal — Full-Stack AI Web & Mobile Developer**
