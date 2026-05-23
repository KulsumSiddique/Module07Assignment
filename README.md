# To-Do List App (Module 07 Assignment)

A Flutter project demonstrating a To-Do List UI with navigation and dynamic list updates.

## Getting Started

To ensure a consistent development environment and easily manage dependencies, a `Makefile` is provided.

### Prerequisites
- Flutter SDK installed and configured.
- A connected device or emulator.

### Setup & Run
Run the following commands in your terminal:

1. **Get Dependencies:**
   ```bash
   make setup
   ```
   *Alternatively:* `flutter pub get`

2. **Run the App:**
   ```bash
   make run
   ```
   *Alternatively:* `flutter run`

### Other Commands
- `make clean`: Deletes the build/ and .dart_tool/ directories.
- `make build`: Builds a debug APK.
- `make lint`: Runs the Flutter analyzer to check for issues.
- `make test`: Runs unit tests (if any).

## Project Structure
- `lib/main.dart`: Contains the entire application code (Models, Screens, and Widgets).
- `pubspec.yaml`: Manages project dependencies and assets.
