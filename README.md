# Flutter Calculator

A calculator application built with Flutter and Dart, available directly in your browser.

**[Try the live calculator](https://flutter-calculator-drab.vercel.app/)** · [Visit my portfolio](https://syed-portfolio-three-blond.vercel.app/)

## Features

- Addition, subtraction, multiplication and division.
- Decimal input and clear/reset.
- Division-by-zero error handling.
- One Flutter codebase with a web release and native platform support.

## Try it

The [live Vercel deployment](https://flutter-calculator-drab.vercel.app/) requires no installation or account. Try these examples.

| Input | Expected result |
| --- | --- |
| `7 + 5 =` | `12` |
| `2.5 × 5 =` | `12.5` |
| `8 ÷ 0 =` | `Error` |

To run locally, install Flutter and select a device or emulator.

```sh
flutter pub get
flutter run
```

Use `flutter run -d chrome` to run the web application locally.

## Implementation

[CalculatorScreen](lib/main.dart) tracks the display, first operand and selected operator. Each calculation evaluates two operands using Dart floating-point numbers.

## Tests

```sh
flutter analyze
flutter test
```

The [widget tests](test/widget_test.dart) cover addition, decimal multiplication and division by zero. All three passed during the initial Vercel production build.

## Deployment

- **Platform:** Vercel
- **Production branch:** `main`
- **Build:** [Linux build script](scripts/build-vercel.sh)
- **Configuration:** [vercel.json](vercel.json)
- **Static output:** `build/web`
- **Live website:** [flutter-calculator-drab.vercel.app](https://flutter-calculator-drab.vercel.app/)

Vercel is connected to this GitHub repository and builds changes on the production branch. The build installs a pinned Flutter SDK, runs the widget tests and produces the web release. No application API keys or databases are required.

To create a local static release, run `flutter build web --release`.
