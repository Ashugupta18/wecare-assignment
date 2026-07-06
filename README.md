# WeCare – Real-Time Healthcare Coordination App

A Flutter application demonstrating real-time coordination between **Doctor**, **Patient**, and **Nurse** using Firebase Firestore, Google Maps, and GetX.

## Features

### Doctor
- View today's appointments
- View appointment details
- Update appointment status
- Assign nurse to patient
- Real-time status updates

### Patient
- View upcoming appointment
- Live appointment status updates
- Track assigned nurse on Google Maps
- Automatic appointment completion screen

### Nurse
- Start/Stop visit
- Live GPS location tracking
- Real-time location updates to Firebase
- Visit completion flow

---

## Tech Stack

- Flutter
- GetX
- Firebase Cloud Firestore
- Google Maps Flutter
- Geolocator
- Dart

---

## Project Structure

```
lib/
 ├── core/
 ├── features/
 │   ├── auth/
 │   ├── doctor/
 │   ├── patient/
 │   └── nurse/
 ├── models/
 ├── routes/
 └── main.dart
```

---

## Real-Time Features

- Doctor updates appointment status in real time.
- Patient receives status updates automatically.
- Nurse location is synced with Firestore.
- Patient tracks the nurse live on Google Maps.

---

## Screenshots

Screenshots are available in the submission PDF.

---

## Setup

1. Clone the repository

```bash
git clone https://github.com/Ashugupta18/wecare-assignment.git
```

2. Install packages

```bash
flutter pub get
```

3. Configure Firebase

- Add your own `google-services.json`
- Configure your Firebase project

4. Configure Google Maps

- Add your own Google Maps API Key

5. Run the project

```bash
flutter run
```

---

## Author

**Ashutosh Gupta**

GitHub:
https://github.com/Ashugupta18
