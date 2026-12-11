# WASL – وَصْل
Connect More. Experience More. · عالمك أقرب، وصوتك مسموع.

مطوّر التطبيق: **محمد الحطامي**

The Flutter app lives at the **root of this repository** (`pubspec.yaml`, `lib/`,
`android/`, `ios/`). The database and docs are in `backend/` and `docs/`.

## Status
| Item | Status |
|---|---|
| Repo structure, docs | DONE |
| Flutter app: theme, ARB l10n (ar/en, RTL), Riverpod, go_router, Supabase email auth, profile read | DONE — `flutter analyze` clean, 5 tests pass |
| android/ + ios/ folders | DONE — generated with `flutter create`, committed |
| Migrations 0001–0004 + RLS | WRITTEN — not executed against Postgres yet |
| GitHub Actions (tests, android, ios) | DONE — pinned to Flutter 3.50.3 |
| Logo, app icon, splash, onboarding | PENDING |
| Google/Apple/phone sign-in, 2FA | PENDING |
| Remaining 9 languages | PENDING |
| Signed APK/AAB, IPA | BLOCKED (keystore / Apple certificates) |
| Everything in Phases 3–10 | PENDING |

## Run it
```bash
flutter pub get
flutter gen-l10n
flutter run \
  --dart-define=SUPABASE_URL=<your project url> \
  --dart-define=SUPABASE_ANON_KEY=<your anon key>
```
Without the two dart-defines the app opens a “Backend not configured” screen.

## Build an APK
```bash
flutter build apk --release \
  --dart-define=SUPABASE_URL=<url> \
  --dart-define=SUPABASE_ANON_KEY=<anon key>
```
The release build is signed with the debug key until you add a keystore.

See `docs/deployment.md` for Supabase setup and CI secrets.
