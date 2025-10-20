# Project Blueprint

## Overview

This document outlines the project's purpose, features, design principles, and development plan. It serves as a single source of truth for the application's architecture and future development.

## Implemented Features & Style

*This section will be updated as new features and styles are implemented.*

*   **Initial Project Setup:** A default Flutter counter application.

## Current Plan: UI and Theming Overhaul

### 1. Purpose and Capabilities

The goal of this update is to transform the default Flutter application into a visually appealing and well-structured application, adhering to modern design principles. This will serve as a strong foundation for future feature development.

### 2. Plan and Steps

1.  **Add Dependencies:**
    *   Add `google_fonts` for rich typography.
    *   Add `provider` for robust state management, starting with theme control.

2.  **Refactor `lib/main.dart`:**
    *   **Create `ThemeProvider`:** A `ChangeNotifier` class to manage the application's theme (light, dark, system).
    *   **Define `ThemeData`:**
        *   Create `lightTheme` and `darkTheme` using `ThemeData`.
        *   Utilize `ColorScheme.fromSeed` with a primary color (e.g., `Colors.deepPurple`) for a modern Material 3 look.
        *   Define a custom `TextTheme` using `google_fonts` (e.g., Oswald for headlines, Roboto for body text).
        *   Customize component themes like `appBarTheme` and `elevatedButtonTheme` for a consistent look.
    *   **Integrate Provider:** Wrap the `MyApp` widget with a `ChangeNotifierProvider` to make the `ThemeProvider` available throughout the app.
    *   **Update `MyApp`:**
        *   Consume the `ThemeProvider` to set `theme`, `darkTheme`, and `themeMode`.
    *   **Re-design `MyHomePage`:**
        *   Add a theme toggle `IconButton` to the `AppBar`.
        *   Redesign the body to showcase the new theme, including examples of typography and buttons.
        *   Replace the counter with a more visually engaging layout.

3.  **Verification:**
    *   Run `flutter pub get`.
    *   Ensure the application compiles and runs without errors.
    *   Verify that the theme toggle works correctly and that the new fonts and styles are applied.
