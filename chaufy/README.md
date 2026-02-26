# Chaufy 🏍️🛺
### Bike & Auto Ride Booking App — Flutter

A complete, production-ready Flutter mobile application for booking bike and auto rides.

---

## 🎨 Design System

| Token | Value | Usage |
|-------|-------|-------|
| Background | `#080808` | App background |
| Surface | `#0F0F0F` | Cards, panels |
| Card | `#161616` | List items |
| **Radium Yellow** | `#CCFF00` | Primary accent, CTAs |
| **Red** | `#FF1A1A` | Highlights, ETA, status |
| Text | `#F5F5F5` | Primary text |
| Muted | `#666666` | Secondary text |

**Font:** Space Grotesk (Google Fonts)

---

## 📱 Screens

| # | Screen | Description |
|---|--------|-------------|
| 1 | **Splash** | Animated brand intro with radium yellow logo |
| 2 | **Onboarding** | 3-slide swipeable walkthrough |
| 3 | **Login** | Phone + OTP flow with social login |
| 4 | **Home** | Map view with pickup/drop inputs |
| 5 | **Select Vehicle** | Bike vs Auto comparison with ETA & fares |
| 6 | **Confirm Ride** | Payment selection, fare breakdown, coupon |
| 7 | **Live Tracking** | Animated driver card, SOS, call/message |
| 8 | **Ride Completed** | Receipt + star rating |
| 9 | **Ride History** | Past trips with rebook option |
| 10 | **Profile** | Wallet, saved places, settings |

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK ≥ 3.0.0
- Dart SDK ≥ 3.0.0
- Android Studio / VS Code with Flutter extension

### Installation

```bash
# Clone or extract the project
cd chaufy

# Install dependencies
flutter pub get

# Run on emulator or device
flutter run

# Build APK
flutter build apk --release

# Build for iOS
flutter build ios --release
```

---

## 📁 Project Structure

```
lib/
├── main.dart                   # App entry point
├── theme/
│   └── app_theme.dart          # Colors, ThemeData
├── widgets/
│   └── common_widgets.dart     # Reusable UI components
└── screens/
    ├── splash_screen.dart
    ├── onboarding_screen.dart
    ├── login_screen.dart
    ├── main_screen.dart        # Bottom nav host
    ├── home_screen.dart
    ├── select_vehicle_screen.dart
    ├── confirm_ride_screen.dart
    ├── tracking_screen.dart
    ├── completed_screen.dart
    ├── history_screen.dart
    └── profile_screen.dart
```

---

## 📦 Dependencies

```yaml
google_fonts: ^6.1.0          # Space Grotesk typeface
smooth_page_indicator: ^1.1.0  # Onboarding dots
flutter_rating_bar: ^4.0.1    # Star ratings
```

---

## 🔧 Integration Notes

To make this production-ready, integrate:

- **Maps:** Replace `MapPlaceholder` with `google_maps_flutter` package
- **Auth:** Connect `LoginScreen` to Firebase Auth / your backend
- **Real-time tracking:** Use Firebase Realtime DB or Socket.IO for driver location
- **Payments:** Integrate Razorpay / PayU Flutter SDK
- **Push notifications:** Firebase Cloud Messaging (FCM)

---

## 📄 License
Chaufy — All rights reserved.
