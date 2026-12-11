#!/usr/bin/env bash
# Regenerates the android/ and ios/ platform folders if they are ever deleted
# or need to be recreated from scratch. They are already committed, so you
# normally do NOT need to run this.
set -euo pipefail
cd "$(dirname "$0")/.."
flutter create --platforms=android,ios --org app.wasl --project-name wasl_mobile .
flutter pub get
flutter analyze
flutter test
echo "Done. Review android/ and ios/, then commit."
