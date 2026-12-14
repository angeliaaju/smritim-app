# Flutter Testing and Validation

This guide records the standard local checks for the Smritim Flutter client.

## Prerequisites

- Flutter SDK compatible with the Dart constraint in `pubspec.yaml` (`>=3.0.0 <4.0.0`)
- Dependencies available from the configured package sources
- A configured Smritim API only for tests or manual flows that make network requests

## Install dependencies

Run from the repository root:

```bash
flutter pub get
```

## Static analysis

Run the analyzer and address actionable diagnostics before submitting changes:

```bash
flutter analyze
```

## Unit and widget tests

Run the repository's Dart/Flutter test suite:

```bash
flutter test
```

To run a single test file:

```bash
flutter test test/path_to_test.dart
```

Replace the example path with an existing test file in the repository.

## Integration tests

The project includes an `integration_test/` directory and declares Flutter's `integration_test` package as a development dependency. Run an integration test on a configured device or emulator:

```bash
flutter test integration_test
```

Integration tests may require a running backend and environment-specific configuration. Do not use real patient information or production credentials in test runs.

## Formatting

Check Dart formatting:

```bash
dart format --output=none --set-exit-if-changed .
```

Apply formatting locally when needed:

```bash
dart format .
```

## Before opening a pull request

- [ ] Dependencies resolve with `flutter pub get`.
- [ ] `flutter analyze` completes and relevant findings are addressed.
- [ ] Relevant unit/widget tests pass with `flutter test`.
- [ ] Relevant integration tests are run when the change affects an end-to-end flow.
- [ ] No API keys, credentials, production data, or patient-identifiable information are committed.
- [ ] The pull request describes checks that were actually run and any checks that could not be run.

This guide documents available Flutter validation commands; it does not claim that the current repository has passed them.
