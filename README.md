# Smritim | Patient Medication & Safety Platform

A Flutter application for medication-adherence workflows, symptom reporting, and clinical safety operations.

> Smritim brings patient-facing adherence and reporting flows together with clinician and hospital-administration workflows.

## Product capabilities

### Patient experience
- Medication-adherence confirmation
- Conversational chatbot
- Symptom reporting with rule-based suggestions
- English and Malayalam localization

### Clinical workflows
- Clinician alert review
- Creation of PvPI cases from alerts
- Hospital-administration review and submission workflows
- Safety-event audit support

## System overview

```mermaid
flowchart LR
    P[Patient / Caregiver] --> APP[Smritim Flutter App]
    C[Clinician] --> APP
    H[Hospital Admin] --> APP
    APP --> API[Smritim REST API]
    API --> DB[(MySQL)]
```

The mobile client communicates with the Smritim backend over REST APIs. Role-specific operations are enforced by the backend.

## Technology

- **Client:** Flutter, Dart
- **Backend integration:** REST API
- **Platform support:** Android, iOS, Web, Windows, macOS and Linux project scaffolding

## Run locally

Requirements: Flutter SDK and access to a running Smritim API.

```bash
flutter pub get
flutter run --dart-define=API_BASE_URL=http://localhost:3000/api
```

Use the API base URL and port configured for your backend environment.

## Repository layout

```text
lib/
├── chatbot/
├── config/
├── flows/
├── screens/
├── theme/
├── utils/
├── widgets/
├── api_client.dart
└── main.dart
```

## Related repositories

- [Smritim Backend](https://github.com/Angeliaaju/smritim-backend)
- [Smritim Privacy](https://github.com/Angeliaaju/smritim-privacy)

## Security

- Do not commit real environment files, API keys, database credentials, or signing secrets.
- Keep local configuration in ignored environment files and document required variables with safe examples.
- Review the privacy and data-handling requirements before deploying with real patient information.

## Project status

This repository contains the Flutter client. Deployment readiness, clinical validation, privacy review, and regulatory suitability must be assessed separately for each target environment.
