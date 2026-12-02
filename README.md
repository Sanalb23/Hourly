# Hourly

Android app built with Flutter to track worked hours and calculate earnings based on an hourly rate.

Built as a small, self-contained application for personal use, with local persistence.

---

## Project Features

- **Configuration**
  - Set hourly rate

- **Entry Management**
  - Register worked time entries
  - Edit and delete existing entries
  - Entries are grouped by date

- **Filtering**
  - Filter entries by:
    - This month
    - Last 3 months
    - Year to date
    - All time
    - Custom month

- **Statistics**
  - Total hours worked
  - Total earnings

- **Local Persistence**
  - All data is stored locally
  - No external database or cloud sync

- **Localization**
  - Multi-language support in English and Spanish
  - Automatically follows the device language (with English fallback)
  - Quick language toggle in the app bar (persisted automatically)

---

## Technical Notes

- State is managed with Riverpod
- Persistence is handled via Hive behind repository abstractions
- Calculations are derived from application state
- Localization is handled with `easy_localization` using JSON translation files in `lib/assets/translations/`

---

## Status

Active personal project.

---

## Tech Stack

**Core**
- Flutter
- Dart

**State Management**
- Riverpod

**Persistence**
- Hive (local storage)

**UI**
- Custom animated UI components

**Localization**
- easy_localization (English & Spanish)

---

## App Behavior


### Hourly rate validation
![Hourly rate validation](https://github.com/user-attachments/assets/88cfc81e-bbc1-4697-9626-ec2e73dfadd9)

### Time entry management
![Time entry CRUD](https://github.com/user-attachments/assets/97f5c7ef-88e7-47a6-8057-3a7ac1abbe7a)

### Date-based filtering
![Date filters](https://github.com/user-attachments/assets/c22f3362-1958-45df-9fbb-e0fb56ac8dfc)

---

## Running the App

```bash
flutter pub get
flutter run