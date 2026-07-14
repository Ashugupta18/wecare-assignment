# WeCare – Real-Time Healthcare Coordination App

A Flutter application demonstrating real-time coordination between **Doctor**, **Patient**, and **Nurse** using Flutter, Firebase Firestore, Google Maps, GetX, and background location services.

---

## Features

### Doctor
- View today's appointments
- View appointment details
- Update appointment status
- Assign nurse to patient
- Real-time appointment updates

### Nurse
- View assigned home visits
- Start and end visit
- Visit status workflow:
  - Waiting
  - Arrived
  - In Progress
  - Completed
- Live GPS location tracking
- Background location tracking
- Offline location queue with automatic synchronization
- Background upload counter displayed when returning to foreground

### Patient
- View appointment details
- Real-time appointment status
- Live nurse location on Google Maps
- "Time since last update" indicator
- Appointment completed screen

---

## Additional Assignment Features

- Background location tracking using Flutter Background Service
- Offline location queue using Hive
- Automatic synchronization when internet is restored
- Firebase Firestore real-time updates
- Unit tests for offline queue functionality

---

## Tech Stack

- Flutter
- Dart
- GetX
- Firebase Cloud Firestore
- Google Maps Flutter
- Geolocator
- Flutter Background Service
- Hive
- Internet Connection Checker Plus

---

## Project Structure

```
lib/
 ├── core/
 │   ├── services/
 │   ├── theme/
 │   └── widgets/
 ├── features/
 │   ├── auth/
 │   ├── doctor/
 │   ├── nurse/
 │   └── patient/
 ├── models/
 ├── routes/
 └── main.dart
```

---

## Real-Time Workflow

1. Doctor assigns a nurse to the patient.
2. Nurse receives assigned home visits.
3. Nurse starts the visit.
4. Background location tracking continuously uploads location.
5. If internet is unavailable, locations are queued locally.
6. Queued locations automatically sync when connectivity returns.
7. Patient sees the nurse's live location and the last update time.
8. Nurse updates visit status through:
   - Waiting
   - Arrived
   - In Progress
   - Completed
9. Patient automatically sees the completed visit screen.

---

## Testing

Run unit tests:

```bash
flutter test
```

Build Android APK:

```bash
flutter build apk --release
```

---

## Setup

### Clone the repository

```bash
git clone https://github.com/Ashugupta18/wecare-assignment.git
```

### Install dependencies

```bash
flutter pub get
```

### Configure Firebase

- Add your own `google-services.json`
- Configure your Firebase project

### Configure Google Maps

- Add your Google Maps API Key

### Run the project

```bash
flutter run
```

---

## Author

**Ashutosh Gupta**

GitHub:
https://github.com/Ashugupta18
