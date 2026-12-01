# Tip Calculator | Flutter App

**A refined, real-time bill and gratuity calculator with effortless group splitting.**

A polished Flutter application created for **InternCircle — App Development Internship, Project 02**. Enter a bill, choose a tip percentage, set the number of people, and view the updated breakdown instantly.

> Built from the supplied InternCircle Project 02 learner guide. The guide's required calculation check — bill 1000, tip 10%, 4 people — returns **275.00 per person**.

## Project at a glance

- **Project:** Tip Calculator
- **Track:** App Development
- **Framework:** Flutter
- **Language:** Dart
- **Level:** Beginner
- **Estimated effort:** About 4 hours
- **Core concepts:** `StatefulWidget`, `setState`, `TextField`, `Slider`, `IconButton`, safe parsing, number formatting

## Features

- Live bill amount entry with decimal keyboard
- Tip slider from 0% to 30%
- People counter with plus/minus controls
- Counter safeguards: minimum 1 person and maximum 99 people
- Instant bill, tip, tip-per-person, and total-per-person calculations
- Invalid, empty, or negative input safely treated as 0
- Currency values formatted to two decimal places
- Responsive layout for narrow phone screens and wider browser windows
- Reset action to restore the default state

## Calculation logic

Let:

- `bill` = bill subtotal
- `tipPercent` = selected tip percentage
- `people` = number of people sharing

```text
tip              = bill × tipPercent ÷ 100
total             = bill + tip
tipPerPerson      = tip ÷ people
totalPerPerson    = total ÷ people
```

### Required sample calculation

| Input | Value |
|---|---:|
| Bill | 1000.00 |
| Tip percentage | 10% |
| Number of people | 4 |
| Tip amount | 100.00 |
| Total bill | 1100.00 |
| Tip per person | 25.00 |
| **Total per person** | **275.00** |

## Technology stack

- Flutter SDK
- Dart
- Material 3 widgets
- Flutter's built-in state management (`setState`)
- No external runtime packages required

## Run the project

### Option A — Run in DartPad (no local installation)

The learner guide recommends DartPad as a free browser-based Flutter editor.

1. Open [DartPad](https://dartpad.dev/).
2. Choose **Flutter** mode.
3. Open `lib/main.dart` from this repository and copy its contents into the editor.
4. Press **Run**.
5. Resize the output panel to inspect the phone-width layout.

DartPad runs the app in the browser; the full repository is provided for GitHub version control and local Flutter development.

### Option B — Run locally with Flutter

#### Prerequisites

Install Flutter and ensure the Flutter SDK is available in your terminal. Verify the installation:

```bash
flutter --version
flutter doctor
```

#### Launch

1. Download and extract this repository ZIP.
2. Open a terminal in the extracted `tip_calculator_project` folder.
3. Fetch dependencies:

   ```bash
   flutter pub get
   ```

4. List available devices:

   ```bash
   flutter devices
   ```

5. Run on a connected device, emulator, or supported desktop/browser target:

   ```bash
   flutter run
   ```

   To run in Chrome, if Chrome is configured as a Flutter target:

   ```bash
   flutter run -d chrome
   ```

6. To create a release APK for Android:

   ```bash
   flutter build apk --release
   ```

   The APK is generated at:

   ```text
   build/app/outputs/flutter-apk/app-release.apk
   ```

## Validation checklist

- [x] Bill amount is entered through a `TextField`
- [x] Tip percentage is controlled by a 0–30 `Slider`
- [x] People count uses plus/minus controls
- [x] People count cannot fall below 1
- [x] State changes refresh the interface with `setState`
- [x] Invalid or empty input does not crash the app
- [x] Tip and total are calculated from current values
- [x] Amounts display two decimal places
- [x] Sample: 1000, 10%, 4 people → 275.00 per person

## Run automated tests

From the project root:

```bash
flutter test
```

For static analysis:

```bash
flutter analyze
```

## Learning outcomes

This project demonstrates practical familiarity with:

- Stateful Flutter interface construction
- Reactive UI updates with `setState`
- Defensive parsing with `double.tryParse`
- Interactive slider and counter controls
- Derived calculations through getters
- Consistent numeric formatting
- Responsive presentation and basic widget testing

## Credits

Created as a learner project for **InternCircle App Development Internship — Project 02: Tip Calculator**.

The project guide specifies the learning objectives and required behavior. This repository implements those requirements with an enhanced, contemporary interface.

---

**A thoughtful interface. Accurate calculations. A seamless split.**
