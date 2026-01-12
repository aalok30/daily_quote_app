# Daily Quote App

A beautiful, production-quality Flutter application that provides daily inspiration. Built as part of the Mobile Application Developer Assignment using advanced AI tools.

## 📱 Assignment Details

**Mobile Application Developer Assignment: Build a Simple App Using AI Tools**

This project fulfills the requirements for the "Daily Quote App" assignment.

**Core Requirements Implemented:**
- ✅ **Random Quotes**: Displays a random quote on the home screen (using `dummyjson.com`).
- ✅ **Favorites**: Users can favorite quotes and view them in a separate, persisted list.
- ✅ **Share Functionality**: Users can share quotes via the system share sheet.
- ✅ **Persistence**: Favorites are saved locally using `shared_preferences`.

**Design Requirements:**
- ✅ **Stitch/Figma**: Implemented a design inspired by Stitch (Google's design tool).
- **Design Link**: [Stitch Project Design](https://stitch.withgoogle.com/projects/2009985126210927254)

## 🛠 Setup Instructions

### Prerequisites
- Flutter SDK (Latest Stable)
- Dart SDK

### Installation
1.  Navigate to the project directory:
    ```bash
    cd daily_quote_app
    ```
2.  Install dependencies:
    ```bash
    flutter pub get
    ```
3.  Run the app:
    ```bash
    flutter run
    ```

## 🤖 AI Coding Approach

This entire application was built using **Antigravity**, an advanced AI coding agent powered by Google's Gemini models.

**Workflow:**
1.  **Planning Phase**: 
    - The AI analyzed the initial requirements and proposed a clean architecture (MVVM-style with Providers).
    - It created an `implementation_plan.md` to outline models, services, and UI components before writing code.
2.  **Iterative Execution**:
    - **Step 1: Core Logic**: Implemented `ApiService` (initially with `quotable.io`, then debugged and switched to `dummyjson.com` autonomously) and `StorageService`.
    - **Step 2: UI Implementation**: Built the basic UI with Material 3.
    - **Step 3: Design Refinement**: The user provided a Stitch design URL. The AI analyzed the design (Teal accents, Playfair Display font, specific layout) and refactored the app to match it pixel-perfectly.
    - **Step 4: Feature Expansion**: Added Tab Navigation and an Animated Theme Toggle based on user feedback.
3.  **Verification**: 
    - The AI autonomously ran `flutter analyze` to catch and fix linting errors.
    - It updated the code structure (e.g., fixing `statefulWidget` structure in `MainScreen`) proactively.

**Key Techniques Used:**
- **Task Decomposition**: Breaking down complex features (like "Theme Toggle") into small, clear steps (Provider -> UI -> Animation).
- **Self-Correction**: Detecting when an API endpoint was down and finding a replacement without user intervention.
- **Context Awareness**: referencing specific files and lines when errors occurred.

## 🧰 AI Tools Used

- **Antigravity (Google Deepmind)**: The primary AI agent used for writing code, planning, and debugging.
- **Gemini 1.5 Pro**: The underlying model powering the reasoning and code generation.
- **Stitch**: Used for referencing the UI design system.

---

*Submission for Mobile Application Developer Assignment.*
