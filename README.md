# Flutter Calculator

A single-screen calculator built with Flutter and Dart. It performs addition, subtraction, multiplication and division with decimal input.

## Try it

With Flutter installed and a device or emulator available, run

```sh
flutter pub get
flutter run
```

Enter `2.5 × 5 =` to see `12.5`. Enter `8 ÷ 0 =` to see the error state. Press **C** to clear the current selection and start again.

## Implementation

[CalculatorScreen](lib/main.dart) tracks the display, first operand and selected operator. Each calculation evaluates two operands. The app uses Dart floating-point numbers.

## Checks

Run `flutter analyze` and `flutter test`. The [widget tests](test/widget_test.dart) cover addition, decimal multiplication and division by zero.

## Web deployment

Run locally in a browser with `flutter run -d chrome`. For the static release, use `flutter build web --release`, which produces `build/web`.

This repository includes [Vercel configuration](vercel.json) and a [Linux build script](scripts/build-vercel.sh) that installs a pinned Flutter SDK, runs the widget tests, and builds the static site. Import the repository into Vercel with its root directory set to the repository root. The build requires network access to the official Flutter SDK and Dart package registries; no application API keys or database are required. A live URL should only be shared after Vercel reports a successful deployment and the calculator is tested in the browser.
