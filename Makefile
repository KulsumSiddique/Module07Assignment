# Flutter Project Management Makefile

.PHONY: setup clean run build test lint

# Initial setup: Get dependencies
setup:
	flutter pub get

# Clean the project
clean:
	flutter clean

# Run the app in debug mode
run:
	flutter run

# Build the debug APK
build:
	flutter build apk --debug

# Run unit tests
test:
	flutter test

# Run linter
lint:
	flutter analyze
