# SaySlow

Original offline Flutter app for **simple communication pacing**. Prepared phrase cards + manual one-word-at-a-time reveal + `Show me only this` large phrase display. No speech synthesis, no cloud, no account, no network, no external API, no hardware requirement, no medical claim.

Research and originality report: `docs/originality-research.md`; no unprecedentedness claim; saturated AAC/household-boundary competitors reviewed.

## Features

- Starter phrases + custom phrases.
- Search, category filter, favorites.
- `Show phrase`, manual `Reveal next word`, `Previous word`, `Start over`, `Show me only this`.
- Large readable selectable text; responsive mobile/desktop; system light/dark; no excessive animation.
- Local `shared_preferences` persistence; corrupt-data error; loading/error/empty; save error.
- No network/secrets/accounts. Add/Delete confirmation.
- Android APK + Flutter Web same codebase.

## Quality / build

```sh
flutter pub get
dart format .
flutter analyze
flutter test
flutter build apk --release
flutter build web --release --base-href /say-slow/
```

Local outputs `build/apk/app-release.apk`, `build/app/outputs/flutter-apk/app-release.apk`, `build/web`.

## Published

- GitHub: `https://github.com/Light1755/say-slow`
- Web: `https://light1755.github.io/say-slow/`
- Android APK: `https://github.com/Light1755/say-slow/releases/download/v1.0.0/app-release.apk`
- Release: `https://github.com/Light1755/say-slow/releases/tag/v1.0.0`

## Scope

Not AAC replacement, speech therapy, legal/medical advice, or guaranteed communication outcome. No speech output.
