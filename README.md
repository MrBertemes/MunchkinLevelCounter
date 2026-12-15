# Munchkin Level Counter

A small Flutter app for tracking each player's level and gold during a game of Munchkin.

## Features

- Pick 3, 4, 5 or 6 players
- All players fit on one screen, no scrolling, from iPhone SE up to Pro Max
- Rename each player by tapping their name
- Raise or lower each player's level from 1 to 10; reaching 10 highlights the winner
- Add or remove gold in steps of 100 (it never drops below 0)
- Desk mode: lay the phone flat in the middle of the table, and each player's card sits on their side of the screen, turned to face them (seated clockwise from the bottom edge). The screen stays on and locked to portrait while desk mode is active
- "New game" button resets every level and all gold, and keeps the names
- Light and dark theme: follows the system setting until you pick one with the toggle, and the app remembers your choice
- Munchkin-style font and app icon

## Platforms

Android and iOS only.

## Requirements

- Flutter (stable channel), Dart 3.14 or newer
- Android Studio / Android SDK for Android
- Xcode and CocoaPods for iOS

## Getting started

```sh
git clone git@github.com:MrBertemes/MunchkinLevelCounter.git
cd MunchkinLevelCounter
flutter pub get
flutter run
```

## Testing

```sh
flutter test
```

## Building

```sh
flutter build apk   # Android
flutter build ios   # iOS (requires macOS + Xcode)
```

## Regenerating the app icon

The icon (a gold M with a red +1 badge) comes from `assets/logo.png`. Android's adaptive icon uses `assets/logo_fore.png` on a `#4A2818` background. After changing either image, run:

```sh
dart run flutter_launcher_icons
```

## Project structure

```
lib/
  main.dart            # App entry and routes
  pages/choice.dart    # Player-count selection
  pages/counting.dart  # Game screen, desk mode and game state
  widgets/player.dart  # Level and gold controls for one player
  widgets/theme_toggle.dart  # Light/dark toggle, saved between launches
```

## License

See [LICENSE](LICENSE).
