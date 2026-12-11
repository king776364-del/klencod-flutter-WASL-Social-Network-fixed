// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'WASL';

  @override
  String get tagline => 'Connect More. Experience More.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get signIn => 'Sign in';

  @override
  String get signUp => 'Create account';

  @override
  String get signOut => 'Sign out';

  @override
  String welcomeUser(String name) {
    return 'Welcome, $name';
  }

  @override
  String get setupTitle => 'Backend not configured';

  @override
  String get setupBody =>
      'Run the app with --dart-define=SUPABASE_URL=... and --dart-define=SUPABASE_ANON_KEY=... (see docs/deployment.md).';

  @override
  String get checkEmail =>
      'Check your email to confirm your account, then sign in.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get passwordTooShort => 'Password must be at least 8 characters';

  @override
  String get language => 'Language';
}
