import 'package:flutter/widgets.dart';

import 'generated/app_localizations.dart';

/// `context.l10n` is nullable in current Flutter versions.
/// The app always installs the delegate, so this accessor keeps the screens
/// readable: `context.l10n.appName`.
extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
