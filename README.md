# DropIt

DropIt is a local-first Flutter app that helps people reduce or quit smoking at their own pace. It turns habits, meal times, and cravings into an adaptive daily plan. All data stays on the device.

<p>
  <img src="docs/screenshots/today.webp" width="200" alt="Today screen with savings, health progress, and the daily plan">
  <img src="docs/screenshots/plan.webp" width="200" alt="Day plan timeline with smoked, skipped, and upcoming cigarettes">
  <img src="docs/screenshots/craving.webp" width="200" alt="Craving log with intensity, trigger, and a guided pause">
  <img src="docs/screenshots/records.webp" width="200" alt="Records comparing planned and smoked cigarettes">
</p>

## Features

- Daily plan that tapers as you stay on target, toward quitting or a number you choose
- Cigarette, craving, and trigger logging, with a guided craving pause
- Progress, adherence, and estimated savings
- Reminders and an Android home-screen widget
- JSON backup export and import
- Spanish, English, Portuguese, French, and German

## Development

You need a recent stable Flutter SDK and the Android toolchain. Debug builds need no keys or secrets.

```sh
flutter pub get
flutter analyze
flutter test
flutter run
```

Release builds are signed with a private keystore configured in `android/key.properties`, which is not in the repository.

## Project docs

- [GLOSSARY.md](GLOSSARY.md): the terms used in the code and the app
- [docs/adr](docs/adr): why key design decisions were made
- [docs/store-listing.md](docs/store-listing.md): store descriptions in every language

## License

[MIT](LICENSE)
