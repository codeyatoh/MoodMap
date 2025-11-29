# MoodMap - Retro Mood Tracker

MoodMap is a retro-styled mood tracking application built with Flutter. It allows users to log their daily moods, activities, and notes, providing insights into their emotional well-being through pixel-art visualizations.

## 🚀 Features

- **Mood Logging**: Track your daily mood on a scale from Awful to Great.
- **Activity Tracking**: Record activities associated with your mood (Work, Social, Hobbies, etc.).
- **Journaling**: Add notes to your mood entries.
- **Insights**: View your mood history, average mood, streaks, and weekly trends.
- **Retro Aesthetic**: A unique pixel-art design with nostalgic fonts and colors.
- **Local Storage**: All data is stored locally on your device for privacy.

## 🛠️ Tech Stack

- **Framework**: [Flutter](https://flutter.dev/)
- **Language**: [Dart](https://dart.dev/)
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **Charts**: [fl_chart](https://pub.dev/packages/fl_chart)
- **Fonts**: [google_fonts](https://pub.dev/packages/google_fonts) (Press Start 2P, VT323)
- **Storage**: [shared_preferences](https://pub.dev/packages/shared_preferences)
- **UI Components**: Custom Retro UI widgets

## 📂 Folder Structure

The project is organized as follows:

```
lib/
├── data/          # Static data and constants
├── models/        # Data models (MoodEntry, MoodStats)
├── providers/     # State management (MoodProvider)
├── screens/       # Application screens (Input, Insights, Onboarding)
├── services/      # Business logic and external services (Storage)
├── theme/         # App theme, colors, and text styles
├── utils/         # Utility classes (Responsive layout helpers)
├── widgets/       # Reusable UI components (RetroCard, RetroButton)
└── main.dart      # Application entry point
```

## ⚙️ Installation & Running

1.  **Prerequisites**: Ensure you have Flutter installed and set up on your machine. [Flutter Install Guide](https://docs.flutter.dev/get-started/install)

2.  **Clone the repository**:

    ```bash
    git clone <repository-url>
    cd moodmap
    ```

3.  **Install dependencies**:

    ```bash
    flutter pub get
    ```

4.  **Run the app**:
    ```bash
    flutter run
    ```
    To run on a specific device (e.g., Chrome):
    ```bash
    flutter run -d chrome
    ```

## 📱 Supported Platforms

- Android
- iOS
- Web
- Windows/macOS/Linux (Desktop)

## 🎨 Design System

The app uses a strict retro design system defined in `lib/theme/theme.dart`.

- **Colors**: Pastel retro palette (Peach, Mint, Lavender, etc.)
- **Typography**: 'Press Start 2P' for headers/buttons, 'VT323' for body text.
- **Components**: Thick black borders, flat shadows, and pixelated icons.
