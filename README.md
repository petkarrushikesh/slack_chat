# Slack Chat — Flutter Assignment

A Slack-style chat app built with Flutter and Provider.

## Features
- Login and Sign Up with form validation and error messages
- Simulated authentication; session stored locally with SharedPreferences
- Channel list with unread message counts and active channel highlight
- Message screen with sender name, timestamp and message content
- Send messages in channels and direct messages; messages stored locally
- Direct Messages list with separate DM threads
- Bonus: keyword search with matched text highlighted
- Bonus: simulated incoming messages update unread badges in real time
- Responsive layout: on wide screens the chat opens beside the list

## State management
Provider with ChangeNotifier. AuthProvider holds the signed-in user and
session. ChatProvider holds channels, DMs, messages, unread counts and the
active chat, and calls notifyListeners() after every change.

## Setup
1. Install Flutter.
2. Run `flutter pub get`
3. Run `flutter run`

For the release APK, keep the INTERNET permission in `AndroidManifest.xml` (Google Fonts downloads the font), then run `flutter build apk --release`.

## Notes
Authentication is simulated for this assignment, as requested. Accounts and
messages are stored only on the device. This is not production authentication.
