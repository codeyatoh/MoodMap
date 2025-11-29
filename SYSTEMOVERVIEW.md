# System Overview

This document provides a high-level overview of the MoodMap frontend architecture, explaining how the system works, the purpose of each directory, and the flow of data and navigation.

## 🏗️ Architecture

MoodMap follows a standard Flutter architecture using the **Provider** pattern for state management. The app is structured to separate UI (Screens/Widgets), Business Logic (Providers), and Data (Models/Services).

### Core Concepts

1.  **Screens**: The main views of the application (e.g., `MoodInputScreen`, `InsightsScreen`).
2.  **Providers**: The "glue" that holds state and logic. `MoodProvider` manages the list of mood entries, calculates statistics, and handles data persistence.
3.  **Services**: Handle external operations. `StorageService` manages reading/writing to local storage (Shared Preferences).
4.  **Widgets**: Reusable UI building blocks (e.g., `RetroCard`) that enforce the design system.

## 📂 Directory Breakdown

- **`lib/main.dart`**: The entry point. It sets up the `MultiProvider` to inject the `MoodProvider` into the widget tree and initializes the `MaterialApp` with the custom theme.

- **`lib/screens/`**:

  - `splash_screen.dart`: Shows the logo while checking if the user has onboarded.
  - `onboarding_screen.dart`: A welcome flow for new users.
  - `home_screen.dart`: The main shell that manages the bottom navigation or tab switching between Input and Insights.
  - `mood_input_screen.dart`: The form for logging a new mood. Handles user input and calls `MoodProvider.addMoodEntry`.
  - `insights_screen.dart`: Displays charts and statistics. Consumes data from `MoodProvider.stats`.

- **`lib/providers/`**:

  - `mood_provider.dart`: The central state manager. It loads data on startup, exposes `entries` and `stats` to the UI, and notifies listeners when data changes.

- **`lib/models/`**:

  - `mood_data.dart`: Defines the data structures (`MoodEntry`, `MoodStats`, `WeeklyMoodData`) used throughout the app.

- **`lib/services/`**:

  - `storage_service.dart`: A wrapper around `shared_preferences` to handle JSON serialization/deserialization of mood data.

- **`lib/widgets/`**:

  - `ui/`: Generic UI components like `RetroCard` and `RetroButton` that implement the specific pixel-art styling (borders, shadows).

- **`lib/theme/`**:
  - `theme.dart`: Defines the `RetroColors` palette and the global `ThemeData`.

## 🔄 System Flow

### 1. App Startup

- **`main.dart`** runs.
- **`MoodProvider`** is initialized and immediately calls `_init()` to load data from storage.
- **`SplashScreen`** is displayed. It watches `MoodProvider`.
- Once `MoodProvider` finishes loading (`isLoading` becomes false):
  - If `hasOnboarded` is false -> Navigate to **`OnboardingScreen`**.
  - If `hasOnboarded` is true -> Navigate to **`HomeScreen`**.

### 2. Mood Logging Flow

- User is on **`MoodInputScreen`** (default tab in Home).
- User selects a Mood, Activities, and optional Note.
- User clicks "SAVE".
- `MoodInputScreen` calls `MoodProvider.addMoodEntry()`.
- **`MoodProvider`**:
  1.  Creates a new `MoodEntry` object.
  2.  Adds it to the in-memory list.
  3.  Calls `StorageService` to save the updated list to disk.
  4.  Calls `notifyListeners()`.
- The UI updates automatically to show the success state (Toast).

### 3. Insights Flow

- User switches to **`InsightsScreen`**.
- The screen rebuilds because it is a consumer of `MoodProvider`.
- It accesses `provider.stats` (a getter that calculates stats on the fly or returns cached stats).
- The charts and cards render the latest data (Average Mood, Streak, Weekly Trend).

## 🔌 Component Connections

```mermaid
graph TD
    Main[main.dart] --> Provider[MoodProvider]
    Provider --> Storage[StorageService]

    Main --> Splash[SplashScreen]
    Splash -->|Not Onboarded| Onboarding[OnboardingScreen]
    Splash -->|Onboarded| Home[HomeScreen]
    Onboarding --> Home

    Home --> Input[MoodInputScreen]
    Home --> Insights[InsightsScreen]

    Input -->|Adds Entry| Provider
    Insights -->|Reads Stats| Provider
```

## 🧩 Key Design Patterns

- **Responsive Design**: The `Responsive` utility class allows the app to adapt layout values (padding, font sizes) based on the screen width (Mobile vs Tablet/Desktop).
- **Theme Centralization**: All colors and text styles are referenced from `RetroTheme`, ensuring consistency.
- **Separation of Concerns**: UI widgets do not contain business logic; they only display data and dispatch events to the Provider.
