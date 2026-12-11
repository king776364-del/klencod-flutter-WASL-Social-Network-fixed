# Setup

The Flutter app is the repository root (`pubspec.yaml` at the top level);
`backend/` holds the Supabase SQL.

## 1. Toolchain
Install Flutter **3.50.3 (stable)** or newer, plus the Supabase CLI.
CI pins 3.50.3, so a matching local version avoids surprises.

## 2. First run
From the repository root:
```bash
flutter pub get            # also generates the Arabic/English localizations
flutter gen-l10n           # optional: regenerate l10n explicitly
flutter analyze            # must print "No issues found!"
flutter test               # 5 tests
flutter run --dart-define=SUPABASE_URL=<url> --dart-define=SUPABASE_ANON_KEY=<anon key>
```

The `android/` and `ios/` folders are already committed, so no bootstrap step is
needed. If they are ever deleted, `./scripts/bootstrap_mobile.sh` regenerates them
(`flutter create --platforms=android,ios --org app.wasl --project-name wasl_mobile .`).

## 3. Supabase
```bash
cd backend
supabase link --project-ref <ref>
supabase db push
```

## 4. GitHub secrets
Settings → Secrets and variables → Actions:
- `SUPABASE_URL`
- `SUPABASE_ANON_KEY`

Never put the service-role key in the app or in CI for the mobile build.

## 5. Actions
- `tests` — on every push/PR: pub get, gen-l10n, analyze, test.
- `android-build` — manual or `v*` tag: release APK + AAB artifacts.
- `ios-build` — manual or `v*` tag: unsigned `.app` artifact.

## Still blocked on you
Android keystore, Apple Developer certificates/profiles, Firebase project
(push notifications), app icon and splash art.
