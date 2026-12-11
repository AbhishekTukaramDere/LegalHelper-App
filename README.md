# LegalHelper (NyaySetu)

**A Flutter application exploring AI-assisted legal information and everyday legal workflows for citizens, lawyers, and students.**

LegalHelper brings role-specific dashboards, a Gemini-powered chat interface, legal learning resources, and lawyer workflow tools into one application. The project demonstrates feature-based Flutter development, GetX state management, Firebase integration, and an external LLM API integration.

**Status:** Development prototype. Some workflows connect to Firebase; several content screens use sample data. The AI credential configuration requires remediation before the app is suitable for a public demo or deployment.

[Features](#features) · [Architecture](#architecture) · [Local setup](#local-setup) · [Current limitations](#current-limitations) · [Code walkthrough](#code-walkthrough)

## Features

| Area | What the repository contains |
| --- | --- |
| AI legal assistant | Gemini API integration, chat messages, loading feedback, error handling, and a clear-chat action. |
| Accounts and roles | Firebase email/password authentication, password reset, profile persistence, and citizen, lawyer, and student navigation. |
| Lawyer workflows | Firestore-backed repositories for appointments, clients, invoices, and payment records. Payment records are bookkeeping, not an online payment gateway. |
| Legal discovery | Searchable law-library entries, lawyer profiles, news cards, and categorized document-template listings using sample content. |
| Student learning | Quiz selection by difficulty, timed questions, answer navigation, and results using bundled question data. |
| Interface preferences | Light/dark themes and application translation resources for English, Hindi, and Marathi. Chat-language behavior has a known limitation described below. |

### How the AI integration works

The chat controller passes the current message to `GeminiService`, which sends an HTTP request to the Gemini `generateContent` endpoint with a legal-information prompt. Responses are displayed in the chat UI.

This is an **LLM API integration**. The current chat request does not include previous messages or a document-retrieval pipeline. The active controller uses Gemini; the separate OpenAI service is not the active chat path.

The application is a software prototype, not a source of verified legal advice. Sample legal content and generated answers may be incomplete or outdated; consult current authoritative sources and a qualified professional for actual legal matters.

## Tech stack

| Layer | Technologies |
| --- | --- |
| Application | Flutter, Dart, Material widgets |
| State, navigation, and dependency injection | GetX |
| Authentication and data | Firebase Authentication, Cloud Firestore, Firebase Storage |
| AI integration | Gemini REST API, Dart `http` |
| Local preferences | SharedPreferences |
| UI utilities | Google Fonts, Flutter Markdown, Table Calendar |
| Development checks | Flutter analyzer, `flutter_test` |

The `functions/` directory includes a Python Firebase Functions scaffold and a commented-out JavaScript implementation. It does **not** currently provide the authenticated AI proxy needed for deployment.

## Architecture

Most features follow this separation:

```text
Flutter screens and widgets
        |
        v
GetX controllers and observable state
        |
        +--> Repositories --> Firebase Authentication / Firestore
        +--> Local storage services --> SharedPreferences
        +--> GeminiService --> Gemini API (current prototype path)
```

Route bindings create feature dependencies. Shared models and repositories live outside the screen folders. Startup initializes Firebase, local storage, authentication, and theme services before opening the application.

```text
lib/
  main.dart                    Application startup
  routes/                      GetX pages, route names, and bindings
  core/                        Configuration, services, themes, and translations
  data/
    models/                    Users, appointments, invoices, and other entities
    repositories/              Authentication and Firestore data access
  features/
    ai_chat/                   Chat controller, screen, and widgets
    authentication/            Account screens and controller
    billing/                   Clients, invoices, and payment-record workflows
    calendar/                  Appointment views and controller
    documents/                 Sample document-template catalog
    law_library/               Sample legal-reference catalog
    lawyer_directory/          Sample lawyer profiles and search
    quiz/                      Timed quizzes and results
    ...                        Home, profile, settings, and other features
  services/                    Gemini and other integration services
functions/                     Backend scaffolding; not an active AI proxy
test/                          Starter widget test
```

## Local setup

### 1. Prepare Flutter

Install Flutter and the tooling for your target device, then check your environment:

```sh
flutter doctor
git clone https://github.com/AbhishekTukaramDere/LegalHelper-App.git
cd LegalHelper-App
flutter pub get
```

The checked-in lockfile records **Dart >=3.8.0 <4.0.0** and **Flutter >=3.29.0**. The SDK range in `pubspec.yaml` is broader; use a Flutter release that satisfies the locked dependencies.

### 2. Configure your own Firebase project

Use an isolated development project. Enable email/password sign-in and Cloud Firestore; configure Cloud Storage for upload features. Set appropriate access rules for your project's data.

Following the [official Firebase setup guide](https://firebase.google.com/docs/flutter/setup), install the Firebase CLI and run:

```sh
firebase login
dart pub global activate flutterfire_cli
flutterfire configure
```

Select your own Firebase project and target platforms. Regenerate `lib/firebase_options.dart` and the required platform configuration. Do not rely on the repository's existing Firebase project for local testing.

### 3. Address the AI configuration before using chat

The current `GeminiService` contains a hardcoded API credential. Treat the committed credential as exposed: revoke or rotate it and remove credentials from the tracked source and any affected history. Review the tracked `.env` file as well.

Move privileged AI calls behind an authenticated backend with server-side secret storage. Creating an `.env` file or passing `--dart-define` alone does **not** configure the active service in this revision. The existing backend scaffold does not implement that replacement yet.

### 4. Start the client

After configuring your own services and addressing the AI blocker:

```sh
flutter devices
flutter run
```

Use the app's registration flow with test accounts to explore the role-specific screens. Platform folders are included, but they are not evidence that every platform and plugin combination has been validated.

## Development checks

```sh
flutter analyze
flutter test
```

These are verification commands, not a claim of passing checks. The existing widget test still expects a counter screen and needs replacement with tests for the actual application. A clean build and end-to-end Firebase/AI flow have not been verified as part of this documentation update.

## Current limitations

- **Credentials:** AI key rotation, source cleanup, and a secure backend integration remain required before a public demo.
- **Sample content:** The law library, lawyer directory, news, and document catalog contain bundled examples rather than verified live feeds. Document download actions are simulated.
- **Chat behavior:** Messages are kept in the controller's current-session state. Requests omit conversation history, and the selected UI language is not forwarded to the service. The prompt-language mapping also needs correction.
- **Backend:** Python Functions scaffolding and commented JavaScript are not a deployed chat service.
- **Validation:** The starter test is outdated. Platform behavior, access rules, and configured integrations require testing before a release.

Useful next milestones are replacing the chat credential path, adding meaningful authentication/chat tests, validating the local setup on a target device, and recording screenshots or a short walkthrough from that verified build.

## Code walkthrough

Start here to review the implementation:

- [Application startup](lib/main.dart) and [route bindings](lib/routes/app_pages.dart).
- [AI chat controller](lib/features/ai_chat/controllers/ai_chat_controller.dart).
- [Authentication repository](lib/data/repositories/auth_repository.dart).
- [Appointment repository](lib/data/repositories/appointment_repository.dart) and [billing repository](lib/data/repositories/billing_repository.dart).
- [Quiz controller](lib/features/quiz/controllers/quiz_controller.dart).

## Maintainer

[Abhishek Dere](https://github.com/AbhishekTukaramDere) · [LinkedIn](https://www.linkedin.com/in/abhishekdere04)
