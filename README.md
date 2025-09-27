# Quotes-App-Flutter

Quotes App 📝

A Flutter mini-project that fetches motivational and thematic quotes from the PaperQuotes API and displays them both in-app and as background notifications.

Features

Real-time Quotes: Displays quotes on the main screen with author details.

Background Notifications: Shows quotes periodically (every 2 hours by default) as Android foreground service notifications.

Dynamic Tags & Languages: Users can select a specific tag (e.g., motivation, friendship) and language; notifications update automatically.

Refresh Quotes: Users can manually fetch the next quote from the selected category.

Foreground Service: Runs continuously in the background to deliver timely quotes.

Custom UI: Full-screen background image, centered quote display, and a floating refresh button.

Technical Highlights

Built with Flutter and Dart.

Uses Flutter Background Service for persistent notifications.

Integrates PaperQuotes API for fetching quotes.

Handles permissions using permission_handler.

Supports both iOS and Android (foreground service limited to Android).

Default Behavior

Initial notifications use the “motivation” tag in English.

Users can change the tag and language, which automatically updates the notification feed.

Background service keeps cycling through fetched quotes indefinitely until stopped.
