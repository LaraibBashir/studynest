# StudyNest

**A Flutter interface prototype for planning study sessions.**

StudyNest is a small exercise in turning a mobile design into Flutter widgets, using only the framework itself. It has a login screen, a session list, an add-session sheet and a profile.

**Status:** UI prototype with sample data. Nothing is saved, and sign-in is simulated.

**Stack:** Flutter · Dart · no third-party packages

## Screens

<img src="docs/screenshots/home.png" alt="Home screen with session totals and list" width="230"> <img src="docs/screenshots/profile.png" alt="Profile screen" width="230">

The name, sessions and completion rate shown are fixed sample data. These screenshots were taken before the sample name was changed, so they show the one from the original design.

| Screen | Works | Placeholder |
|---|---|---|
| Login | Show or hide password, loading state | Accepts anything; "Sign up" and "Forgot password?" do nothing |
| Home | Lists sessions; totals update when one is added | Starts with four samples |
| Add session | Adds a title and description | Date and time are fixed |
| Profile | Sign out | Name and statistics are fixed |

## Structure

```mermaid
flowchart LR
    L["LoginScreen"] --> M["MainScreen"]
    M --> H["HomeScreen"]
    M --> P["ProfileScreen"]
    H --> S["AddSessionSheet"]
    S -->|"onAdd callback"| H
    P -->|"sign out"| L
```

- **State stays in one place.** `HomeScreen` owns the list. The sheet reports a new session through a callback and never touches the list.
- **Totals are calculated from the list**, so they cannot disagree with it.
- **Tabs keep their state** through an `IndexedStack`.
- **Repeated elements are shared widgets**: `SessionCard`, `StatBox` and `CustomTextField`.

## Setup

**You need:** Flutter with Dart 3.

```bash
git clone https://github.com/LaraibBashir/studynest.git
cd studynest
flutter create --platforms=android,ios .
flutter pub get
flutter run
```

`flutter create` adds the platform folders, which are not in the repository. Tap **Login** to continue; the sample details are already filled in.

## Known limitations

Sessions cannot be edited, deleted or marked as done, and they disappear when the app closes. Profile figures are fixed and do not match the home screen after changes. There are no automated tests.

## Next steps

1. Connect real date and time pickers.
2. Allow sessions to be completed, edited and deleted.
3. Save sessions on the device.
4. Calculate the profile figures from the session list.

## Author

**Laraib Bashir**, Software Engineering student, Sir Syed University of Engineering & Technology, Karachi. Built in October 2026. The Figma interface design was provided by the course instructor.
