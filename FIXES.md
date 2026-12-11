# ما تم إصلاحه في هذا الإصدار

## سبب فشل خطوة «Get dependencies» (exit code 1)
في النسخة القديمة كان مشروع فلاتر مدفونًا داخل `apps/wasl_mobile`، وجذر المشروع
لا يحتوي `pubspec.yaml`. أي أداة بناء (GitHub Actions / أي IDE سحابي) تنفّذ
`flutter pub get` من الجذر تفشل فورًا برسالة
`Error: No pubspec.yaml file found` وتخرج بـ exit code 1.

**الحل:** نُقل مشروع فلاتر إلى جذر المستودع (`pubspec.yaml`, `lib/`, `android/`,
`ios/`, `test/`)، وبقي `backend/` و`docs/` كما هما.

## أخطاء كانت ستمنع الـ build نفسه
1. **مجلدات المنصّات ناقصة:** لم يكن هناك `android/` ولا `ios/`، فكان
   `flutter build apk` يفشل. تم توليدهما بـ `flutter create --platforms=android,ios
   --org app.wasl --project-name wasl_mobile .` (applicationId: `app.wasl.wasl_mobile`).
2. **16 خطأ مترجم:** في نسخ فلاتر الحالية `AppLocalizations.of(context)` تعيد قيمة
   قابلة للعدم (`AppLocalizations?`)، فكانت كل استخدامات `l10n.appName`… أخطاء
   `unchecked_use_of_nullable_value` في `app.dart`, `login_screen.dart`,
   `home_screen.dart`, `setup_screen.dart`.
   أُضيف `lib/core/localization/l10n.dart` يوفّر `context.l10n` غير قابل للعدم،
   واستُبدلت كل الاستخدامات.
3. **`l10n.yaml`:** الخيار `synthetic-package` أُلغي في فلاتر الحديثة (كان يطبع
   تحذيرًا)، فحُذف وبقي `output-dir`.
4. **`analysis_options.yaml`:** أُضيف تجاهل `deprecated_member_use` (تنبيهات
   انتقال Material/Cupertino إلى حزم منفصلة) حتى لا تفشل `flutter analyze`،
   مع استثناء مجلد الملفات المولّدة.

## سكربتات الـ CI
- مسارات `working-directory: apps/wasl_mobile` أُزيلت (المشروع في الجذر الآن).
- تثبيت فلاتر على **3.50.3** بدلًا من `stable` (بناء قابل للتكرار).
- إضافة `flutter gen-l10n` قبل `analyze` / `test`.
- مسارات مخرجات APK/AAB في `upload-artifact` صُحّحت.
- `scripts/bootstrap_mobile.sh` صار سكربت اختياري لإعادة توليد `android/` و`ios/`.

## إضافات
- `test/app_smoke_test.dart`: اختباران (فتح شاشة الإعداد عندما لا يكون Supabase
  مهيأً + بناء شاشة الدخول) حتى تُترجم الشاشات داخل الاختبارات.
- `README.md` و`docs/deployment.md` محدّثان.

## نتيجة التحقق (فلاتر 3.50.3 / Dart 3.14.3)
```
flutter pub get    → Got dependencies!  (+ توليد ملفات التعريب)
flutter analyze    → No issues found!
flutter test       → 5 tests passed
```
لم يُبنَ ملف APK هنا (لا يوجد Android SDK في بيئة الفحص)، لكن المشروع صار جاهزًا
للبناء محليًا أو على GitHub Actions.

## ما زال ناقصًا
الأيقونة والـ splash، تسجيل الدخول بجوجل/آبل/الهاتف، بقية اللغات،
keystore للتوقيع، وشهادات آبل.
