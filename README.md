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
