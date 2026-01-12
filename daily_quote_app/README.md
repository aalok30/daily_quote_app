# Daily Quote App

A beautiful and simple Flutter application that provides you with a new inspiring quote every day (or whenever you want!). Built with Flutter and Material 3.

## Features

- **Random Quotes**: Get a fresh quote from the Quotable API with a single tap.
- **Favorites**: Save your favorite quotes to view them later, even offline.
- **Sharing**: Share inspiring quotes with friends via system share sheet.
- **Material 3 Design**: Modern, clean, and adaptive UI.
- **Dark Mode Support**: Automatically adapts to your system theme.

## Getting Started

### Prerequisites

- Flutter SDK (Latest Stable)
- Dart SDK

### Installation

1.  Clone the repository (or extract the zip).
2.  Navigate to the project directory:
    ```bash
    cd daily_quote_app
    ```
3.  Install dependencies:
    ```bash
    flutter pub get
    ```
4.  Run the app:
    ```bash
    flutter run
    ```

## Architecture & Tools

- **State Management**: `Provider` - chosen for its simplicity and effectiveness for this scale.
- **Networking**: `http` package for API calls.
- **Persistence**: `shared_preferences` for storing favorite quotes locally.
- **UI Components**: Material 3 widgets (`Cards`, `FloatingActionButtons`, `FilledButtons`).

## AI Tools Used

This project was generated with **Antigravity**, an advanced AI coding assistant by Google Deepmind.

### Workflow

1.  **Planning**: Analyzed requirements and created a detailed Implementation Plan.
2.  **Execution**:
    - Created models and services (`ApiService`, `StorageService`).
    - Implemented `QuoteProvider` for logic.
    - Built UI screens (`HomeScreen`, `FavoritesScreen`).
3.  **Verification**: Analyzed code and fixed lint issues.

## API

Uses the [Quotable API](https://github.com/lukePeavey/quotable) (`https://api.quotable.io/random`).
