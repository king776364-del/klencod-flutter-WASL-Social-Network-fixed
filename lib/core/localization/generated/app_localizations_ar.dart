// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'وَصْل';

  @override
  String get tagline => 'عالمك أقرب، وصوتك مسموع.';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String welcomeUser(String name) {
    return 'أهلاً، $name';
  }

  @override
  String get setupTitle => 'الخادم غير مهيأ';

  @override
  String get setupBody =>
      'شغّل التطبيق مع --dart-define=SUPABASE_URL=... و --dart-define=SUPABASE_ANON_KEY=... (راجع docs/deployment.md).';

  @override
  String get checkEmail => 'تحقق من بريدك لتأكيد الحساب ثم سجّل الدخول.';

  @override
  String get errorGeneric => 'حدث خطأ. حاول مرة أخرى.';

  @override
  String get fieldRequired => 'هذا الحقل مطلوب';

  @override
  String get passwordTooShort => 'يجب ألا تقل كلمة المرور عن 8 أحرف';

  @override
  String get language => 'اللغة';
}
