# MUSA

MUSA (Media Uang yang Bersuara) is an Android application developed to help children with disabilities recognize Indonesian currency and communicate in everyday money-related situations.

The application uses visual references and audio playback across three main activities: learning about money, making transactions, and requesting money.

## Features

- **Learn Money** — Displays Indonesian banknotes and coins with their denominations and spoken references.
- **Money Transactions** — Plays audio examples of simple transaction-related expressions.
- **Request Money** — Provides audio examples for expressing a request for money.
- **Swipe Navigation** — Browse through nine currency denominations using horizontal gestures.
- **Audio Playback** — Plays locally stored audio for each activity and denomination.
- **User Guide** — Includes basic instructions for using the application.

## Tech Stack

- Flutter
- Dart
- Material Design 3
- audioplayers
- Fredoka font

## Project Structure

```text
MUSA/
├── android/
├── assets/
│   ├── audio/
│   ├── fonts/
│   ├── icon/
│   └── images/
├── lib/
│   └── main.dart
├── test/
├── pubspec.yaml
└── analysis_options.yaml
```

## Getting Started

### Requirements

- Flutter SDK
- Dart SDK (compatible with the version specified in `pubspec.yaml`)
- Android device or emulator

### Installation

Clone the repository:

```bash
git clone https://github.com/Sabilangit/MUSA.git
cd MUSA
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

### Build APK

To generate a release APK:

```bash
flutter build apk --release
```

The generated file will be available at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Developer

**Sabil Ahmad**  
Information Technology Student — UIN Antasari Banjarmasin.

Developed as a commissioned application based on client requirements. Responsible for the application implementation, UI development, and audio integration.

## Project Status

Completed.
