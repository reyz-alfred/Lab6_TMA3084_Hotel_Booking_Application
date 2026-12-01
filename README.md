# Azure Bay Resort - Hotel Booking App

A hotel booking app UI built with Flutter and Material 3 for TMA3084 Software Engineering Lab (Lab 6). It covers the UI only: signup, login and booking are not connected to a backend.

## Pages

- **Signup**: full name, email, password and confirm password, with form validation.
- **Login**: email or username and password, with links to Signup.
- **Dashboard**: welcome banner, check-in and check-out **Date Picker**, guest counter, quick links, hotel information.
- **Room List**: **Radio Buttons** (room type), **Slider** (max price), **Checkboxes** (facilities) and an **Expansion Panel** for room details.

## Run the app

```bash
flutter pub get
flutter run
```

## Run the tests

```bash
flutter test --coverage
```

## Project structure

```
lib/
  main.dart            routes and app setup
  theme.dart           colours and theme
  widgets.dart         shared widgets
  signup_page.dart
  login_page.dart
  dashboard_page.dart
  room_list_page.dart
test/
  booking_form_test.dart
```

## Author

Reynoldson Ganing Anak Alfred Jabu - Student ID 102936 - TMA3084, Group G01/SE
