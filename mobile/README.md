# App Jaga Lingkungan (Mobile)

A Flutter application for the **Jaga Lingkungan** platform, allowing citizens to report environmental issues and officers to manage them.

## Prerequisites

Before starting, ensure you have the following installed:

*   **Flutter SDK**: [Install Flutter](https://docs.flutter.dev/get-started/install)
*   **Go** (for the backend): [Install Go](https://go.dev/doc/install)
*   **Android Studio** or **Xcode**: For emulator/simulator setup.

## Backend Setup

The mobile app requires the backend API to be running.

1.  Open a terminal and navigate to the backend directory:
    ```bash
    cd ../backend
    ```
2.  Run the backend server:
    ```bash
    go run cmd/api/main.go
    ```
    The server typically runs on `http://localhost:8080`.

## Mobile App Setup

1.  Navigate to the mobile directory:
    ```bash
    cd mobile
    ```
2.  Install dependencies:
    ```bash
    flutter pub get
    ```

## Configuration

### API Base URL

The application communicates with the backend via a REST API. You may need to configure the `baseUrl` depending on your testing environment.

Open **`lib/providers/auth_provider.dart`** and check `baseUrl`:

```dart
final String baseUrl = "http://localhost:8080/api";
```

*   **Android Emulator**: Use `http://10.0.2.2:8080/api` (Android's special alias for the host's localhost).
*   **iOS Simulator**: Use `http://localhost:8080/api`.
*   **Physical Device**: Replace `localhost` with your computer's local IP address (e.g., `http://192.168.1.5:8080/api`). Ensure your phone and computer are on the same Wi-Fi network.

## Running the App

Run the app on a connected device or emulator:

```bash
flutter run
```

To run specifically on Chrome (web):
```bash
flutter run -d chrome
```

## Folder Structure

*   `lib/screens`: UI screens grouped by feature (auth, report, citizen, officer).
*   `lib/providers`: State management (AuthProvider, ReportProvider, etc.).
*   `lib/models`: Data models.
*   `lib/services`: API service calls.
