# Helper Today - نظام إدارة الطلبات والفواتير الذكي

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.3.0-blue)
![Dart](https://img.shields.io/badge/Dart-3.3.0-blue)
![License](https://img.shields.io/badge/License-MIT-green)
![Platform](https://img.shields.io/badge/Platform-Android-yellow)

**تطبيق ذكي لإدارة المصاريف والطلبات مع قراءة رسائل البنوك تلقائياً**

</div>

---

## 📋 المحتويات

1. [نظرة عامة](#نظرة-عامة)
2. [الميزات الرئيسية](#الميزات-الرئيسية)
3. [البنية التقنية](#البنية-التقنية)
4. [فلو التطبيق](#فلو-التطبيق)
5. [الخدمات الأساسية](#الخدمات-الأساسية)
6. [قواعد البيانات](#قواعد-البيانات)
7. [هيكل الملفات](#هيكل-الملفات)
8. [إعداد البيئة](#إعداد-البيئة)
9. [توثيق مفصل](./FEATURES.md)

---

## 🎯 نظرة عامة

**Helper Today** هو تطبيق Flutter مخصص لإدارة الطلبات والفواتير بطريقة ذكية، مع دعم قراءة رسائل البنوك تلقائياً لتتبع المعاملات المالية. يدعم التطبيق العملتين (SAR/USD) ويوفر تنبيهات ذكية للتذكير بالطلبات المتأخرة وتجاوز الميزانية.

### الفئات المستهدفة

- **المقيمين العاديين**: إدارة المصروفات اليومية بالريال السعودي
- **المغتربين**: دعم متعدد العملات والتحويلات الدولية

---

## ✨ الميزات الرئيسية

### 1. 📦 إدارة الطلبات (Orders)
- إنشاء وتعديل وحذف الطلبات
-跟踪 حالة الطلب (معلق، مدفوع، متأخر)
- دعم الطلبات المتكررة (أسبوعية، شهرية)
- ربط الطلبات بالرسائل البنكية تلقائياً

### 2. 💳 قراءة الرسائل البنكية (SMS Tracker)
- قراءة رسائل البنوك تلقائياً (Android)
- دعم البنوك السعودية: الراجحي، الأهلي، ساب، الإنماء، الفرنسي
- استخراج المبالغ والمعاملات تلقائياً
- **الربط التلقائي الذكي (Auto-linking)**: خوارزمية ذكية لربط الرسائل بالطلبات
  - مطابقة حسب المبلغ (±1% تفاوت)
  - مطابقة حسب التاريخ (±3 أيام)
  - حساب Confidence Score (عالي/متوسط/منخفض)
  - ربط يدوي أو تلقائي للكل

### 3. 🧾 إنشاء الفواتير (Invoices)
- إنشاء فواتير احترافية PDF
- تخصيص الشعارات والمعلومات
- حفظ وتصدير الفواتير

### 4. 📊 التقارير والإحصائيات (Reports)
- ملخص شهري للإنفاق
- تحليل المصروفات حسب الفئة
- تنبيهات الميزانية (60%، 80%، 100%)
- رسوم بيانية تفاعلية

### 5. 🔔 التنبيهات الذكية (Notifications)
- تذكير بالطلبات المتأخرة يومياً 9 صباحاً
- تحذير تجاوز الميزانية
- إشعار برسائل بنكية جديدة
- ملخص أسبوعي كل أحد

### 6. 🔐 الأمان
- قفل التطبيق ببصمة/PIN
- تشفير البيانات المحلية

### 7. 👨‍👩‍👧 تحويلات الأهل (Family Transfers)
- تتبع التحويلات المالية للأهل
- دعم العملات المتعددة (SAR, EGP, USD)
- تقارير شهرية وسنوية

### 8. 🔄 الالتزامات المتكررة (Recurring Commitments)
- إدارة التزامات شهرية/أسبوعية/سنوية
- تنبيهات قبل الاستحقاق
- تحديث تلقائي لتاريخ الاستحقاق

### 9. 🎯 أهداف الادخار (Savings Goals)
- إنشاء أهداف ادخار متعددة
- متابعة التقدم towards goals
- إشعارات عند الوصول لنسبة معينة

### 10. 💰 تقرير الراتب (Salary Report)
- ملخص شامل للراتب والمصروفات
- حساب صافي الراتب
- معدل الادخار
- تفصيل المصروفات حسب الفئة

### 11. 📄 منشئ الفواتير (Invoice Generator)
- إنشاء فواتير PDF احترافية
- طباعة ومشاركة الفواتير

---

## 🏗️ البنية التقنية

### التقنيات المستخدمة

| التقنية | الاستخدام |
|---------|----------|
| **Flutter 3.3** | UI Framework |
| **Dart 3.3** | Language |
| **flutter_bloc** | State Management |
| **go_router** | Navigation |
| **drift** | SQLite Database |
| **awesome_notifications** | Local Notifications |
| **get_it + injectable** | Dependency Injection |
| **freezed** | Immutable Models |
| **pdf + printing** | Invoice Generation |

### الهيكل العام

```
lib/
├── app/
│   ├── di/              # Dependency Injection
│   ├── router/          # GoRouter Configuration
│   ├── observers/       # App Lifecycle
│   └── app.dart         # Root Widget
├── core/
│   ├── constants/       # App Constants
│   ├── design_system/  # Theme & UI Components
│   ├── errors/         # Failures & Exceptions
│   ├── platform/       # Platform Services (SMS)
│   └── utils/           # Utilities (SMS Parser)
├── database/
│   ├── daos/            # Data Access Objects
│   └── tables/          # Database Tables
├── features/
│   ├── dashboard/      # Dashboard Screen
│   ├── orders/         # Orders Feature
│   ├── sms_tracker/    # SMS Reading Feature
│   ├── invoices/       # Invoices Feature
│   ├── reports/        # Reports Feature
│   ├── plans/          # Plan Selection
│   ├── onboarding/     # Onboarding Flow
│   ├── settings/       # App Settings
│   └── categories/     # Categories Management
└── main.dart           # Entry Point
```

---

## 🔄 فلو التطبيق

### فلو首次 تشغيل (First Launch)

```
┌─────────────────────────────────────────────────────┐
│                  FIRST LAUNCH FLOW                  │
└─────────────────────────────────────────────────────┘

[0] Splash Screen
      │ checks SharedPreferences flags
      ├── onboardingDone = false  ──────────────────────┐
      └── onboardingDone = true   ──→ [App Lock Gate]   │
                                                        ▼
 [1] Onboarding Step 1 — Welcome (مرحباً)
 [2] Onboarding Step 2 — Features Tour (الميزات)
 [3] Onboarding Step 3 — SMS Explanation (كيف يعمل؟)
      │ saves: onboardingDone = true
      ▼
 [4] Plan Selection Page
      │ اختيار: مقيم عادي / مغترب
      │ + تحديد الميزانية الشهرية
      │ saves: planSelected = true + planType
      ▼
 [5] SMS Permission Page
      │ [السماح] أو [تخطي]
      │ saves: smsPermissionAsked = true
      ▼
 [6] Notifications Permission Page
      │ [تفعيل التنبيهات] أو [لاحقاً]
      │ saves: notificationsAsked = true
      ▼
 [7] Main App Shell ✅
```

### فلو التشغيل اللاحق (Subsequent Launch)

```
Splash → يقرأ الـ flags → AppLock (لو مفعّل) → Shell مباشرةً ✅
```

### Route Guard Logic

```dart
// route_guards.dart
Future<String> getInitialRoute() async {
  final onboardingDone = await _settingsRepository.isOnboardingDone();
  final planSelected = await _settingsRepository.isPlanSelected();
  final smsAsked = await _settingsRepository.isSmsPermissionAsked();
  final notifAsked = await _settingsRepository.isNotificationsAsked();

  if (!onboardingDone) return '/onboarding';
  if (!planSelected) return '/plans';
  if (!smsAsked) return '/onboarding/permissions';
  if (!notifAsked) return '/onboarding/notifications';

  return '/orders';
}
```

### Screen Flow

```
┌─────────────────────────────────────────────────────┐
│                    MAIN APP SHELL                    │
│  ┌─────────────────────────────────────────────────┐│
│  │           5 Tabs Navigation                      ││
│  ├────────┬────────┬────────┬────────┬──────────────┤│
│  │ 🏠主页  │ 📦订单 │ 💳短信 │ 🧾发票 │ 📊报告        ││
│  │Dashboard│ Orders │ SMS   │Invoices│ Reports      ││
│  └────────┴────────┴────────┴────────┴──────────────┘│
└─────────────────────────────────────────────────────┘
```

---

## 🔔 الخدمات الأساسية

### 1. NotificationService

```dart
// 5 قنوات مستقلة
- overdue_orders    → الطلبات المتأخرة (يومياً 9ص)
- budget_alerts     → تحذيرات الميزانية (فوري)
- sms_detected      → رسائل بنكية جديدة (فوري)
- recurring_reminders → تذكير طلبات متكررة
- weekly_summary    → ملخص أسبوعي (أحد 9ص)
```

### 2. SmsListenerService

```dart
// خدمات قراءة الرسائل
- requestPermission()     → طلب صلاحية قراءة SMS
- readAllMessages()       → قراءة جميع الرسائل
- watchNewMessages()      → مراقبة الرسائل الجديدة
- parseBankSms()          → تحليل رسائل البنوك
```

### 3. SmsParser

```dart
// دعم البنوك
- AlRajhiBank patterns    → الراجحي
- AlAhliBank patterns    → الأهلي
- SabBank patterns       → ساب
- SNB patterns           → الإنماء
- BSF patterns           → الفرنسي
```

### 4. SmsAutoLinkService

```dart
// خدمة الربط التلقائي
- findPotentialMatches()       → البحث عن التطابقات المحتملة
- autoLinkAll()               → ربط الكل تلقائياً
- calculateMatchForSms()      → حساب التطابق لرسالة محددة
- calculateMatchForOrder()    → حساب التطابق لطلب محدد
- getSuggestedOrdersForSms()   → اقتراحات الطلبات للرسالة
- getSuggestedSmsForOrder()   → اقتراحات الرسائل للطلب
- linkSmsToOrder()            → ربط رسالة بطلب
```

### 5. Database Services

```dart
// DAOs
- OrdersDao                    → إدارة الطلبات
- SmsDao                       → إدارة الرسائل
- InvoicesDao                  → إدارة الفواتير
- CategoriesDao                → إدارة الفئات
- PlansDao                     → إدارة الخطط
- ReportDao                    → التقارير
- RecurringCommitmentsDao      → الالتزامات المتكررة
- FamilyTransfersDao           → تحويلات الأهل
- SavingsGoalsDao              → أهداف الادخار
```

---

## 💾 قواعد البيانات

### Tables

| Table | الوصف |
|-------|-------|
| **orders** | الطلبات والمعاملات |
| **sms_records** | الرسائل البنكية المستلمة |
| **invoices** | الفواتير المُنشأة |
| **categories** | فئات المصروفات |
| **user_plans** | خطة المستخدم (عادي/مغترب) |
| **reports** | البيانات المالية المُجمّعة |
| **recurring_commitments** | الالتزامات المتكررة |
| **family_transfers** | تحويلات الأهل |
| **savings_goals** | أهداف الادخار |

### SharedPreferences Keys (SSOT)

```dart
// مفاتيح الـ Flow
onboarding_done        → bool
plan_selected          → bool
plan_type              → 'normal' | 'expat'
monthly_budget         → double
sms_permission_asked   → bool
notifications_asked   → bool
app_lock_enabled       → bool

// إعدادات المستخدم
theme_mode             → int (0=system, 1=light, 2=dark)
locale                → String
dark_mode              → bool
```

---

## 📂 هيكل الملفات

```
lib/
├── app/
│   ├── app.dart                    # Root widget
│   ├── di/
│   │   ├── injection.dart          # DI setup
│   │   ├── injection.config.dart   # Generated
│   │   ├── services_module.dart    # Services
│   │   ├── shared_prefs_module.dart
│   │   └── database_module.dart
│   ├── router/
│   │   ├── app_router.dart         # GoRouter config
│   │   └── route_guards.dart       # Route guards
│   └── observers/
│       ├── app_bloc_observer.dart
│       └── app_lifecycle_observer.dart
├── core/
│   ├── constants/
│   │   ├── app_constants.dart      # App constants
│   │   └── bank_constants.dart     # Bank patterns
│   ├── design_system/
│   │   ├── themes/
│   │   │   └── app_theme.dart      # Theme
│   │   ├── tokens/
│   │   │   ├── app_colors.dart
│   │   │   ├── app_spacing.dart
│   │   │   ├── app_shadows.dart
│   │   │   └── app_typography.dart
│   │   ├── widgets/
│   │   │   ├── bottom_sheet_handle.dart
│   │   │   ├── currency_display.dart
│   │   │   ├── empty_state.dart
│   │   │   ├── status_chip.dart
│   │   │   └── ...
│   │   └── components/
│   ├── errors/
│   │   ├── exceptions.dart
│   │   └── failures.dart
│   ├── platform/
│   │   ├── sms_inbox_service.dart
│   │   ├── sms_listener_service.dart
│   │   ├── sms_permission_service.dart
│   │   └── telephony_sms_service.dart
│   ├── services/
│   │   ├── notification_service.dart    # التنبيهات
│   │   ├── sms_auto_link_service.dart  # الربط التلقائي
│   │   └── data_clear_service.dart
│   └── utils/
│       └── sms_parser/
│           ├── sms_parser.dart
│           ├── sms_normalizer.dart
│           ├── models/
│           │   └── parsed_sms.dart
│           └── bank_patterns/
│               ├── alrajhi_patterns.dart
│               ├── alinma_patterns.dart
│               ├── sab_patterns.dart
│               ├── snb_patterns.dart
│               └── bsf_patterns.dart
├── database/
│   ├── app_database.dart
│   ├── app_database.g.dart         # Generated
│   ├── daos/
│   │   ├── orders_dao.dart
│   │   ├── sms_dao.dart
│   │   ├── invoices_dao.dart
│   │   ├── categories_dao.dart
│   │   ├── plans_dao.dart
│   │   ├── report_dao.dart
│   │   ├── recurring_commitments_dao.dart
│   │   ├── family_transfers_dao.dart
│   │   └── savings_goals_dao.dart
│   └── tables/
│       ├── orders_table.dart
│       ├── sms_records_table.dart
│       ├── invoices_table.dart
│       ├── categories_table.dart
│       ├── user_plans_table.dart
│       ├── recurring_commitments_table.dart
│       ├── family_transfers_table.dart
│       └── savings_goals_table.dart
├── features/
│   ├── dashboard/
│   │   └── presentation/
│   │       └── pages/
│   │           └── dashboard_page.dart
│   ├── orders/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   └── usecases/
│   │   ├── data/
│   │   ├── presentation/
│   │   │   ├── bloc/
│   │   │   ├── pages/
│   │   │   └── widgets/
│   ├── sms_tracker/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── sms_record_entity.dart
│   │   │   └── repositories/
│   │   │       └── sms_repository.dart
│   │   ├── data/
│   │   │   └── repositories/
│   │   │       └── sms_repository_impl.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       ├── pages/
│   │       │   ├── sms_inbox_page.dart
│   │       │   ├── sms_detail_page.dart
│   │       │   ├── bank_management_page.dart
│   │       │   └── smart_linking_page.dart
│   │       └── widgets/
│   ├── invoices/
│   │   ├── domain/
│   │   ├── data/
│   │   └── presentation/
│   │       ├── cubit/
│   │       └── pages/
│   ├── reports/
│   │   ├── domain/
│   │   ├── data/
│   │   └── presentation/
│   │       ├── cubit/
│   │       └── pages/
│   ├── plans/
│   │   ├── domain/
│   │   │   └── entities/
│   │   │       └── user_plan_entity.dart
│   │   ├── data/
│   │   └── presentation/
│   │       └── pages/
│   │           └── plan_selection_page.dart
│   ├── onboarding/
│   │   └── presentation/
│   │       └── pages/
│   │           ├── onboarding_page.dart
│   │           ├── sms_permissions_page.dart
│   │           ├── notification_permissions_page.dart
│   │           └── security_lock_page.dart
│   ├── settings/
│   │   ├── domain/
│   │   │   └── repositories/
│   │   │       └── settings_repository.dart
│   │   ├── data/
│   │   │   └── repositories/
│   │   │       └── settings_repository_impl.dart
│   │   └── presentation/
│   │       ├── cubit/
│   │       └── pages/
│   ├── family_transfers/         # تحويلات الأهل
│   ├── recurring_commitments/    # الالتزامات المتكررة
│   ├── savings_goals/           # أهداف الادخار
│   ├── salary_report/           # تقرير الراتب
│   ├── invoice_generator/       # منشئ الفواتير
│   ├── app_lock/               # قفل التطبيق
│   ├── notifications/          # الإشعارات
│   └── categories/
│       ├── domain/
│       ├── data/
│       └── presentation/
└── main.dart
```

---

## 🛠️ إعداد البيئة

### المتطلبات

- **Flutter SDK**: 3.3.0+
- **Dart SDK**: 3.3.0+
- **Android SDK**: 21+ (Android 5.0)
- **Android Studio** / **VS Code**

### التثبيت

```bash
# 1. Clone the project
git clone https://github.com/your-repo/helper_today.git
cd helper_today

# 2. Install dependencies
flutter pub get

# 3. Generate code
flutter pub run build_runner build --delete-conflicting-outputs

# 4. Run
flutter run
```

### Android Permissions

```xml
<!-- AndroidManifest.xml -->
<uses-permission android:name="android.permission.RECEIVE_SMS"/>
<uses-permission android:name="android.permission.READ_SMS"/>
<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
<uses-permission android:name="android.permission.USE_BIOMETRIC"/>
<uses-permission android:name="android.permission.USE_FINGERPRINT"/>
```

---

## 📱 الشاشة الرئيسية

### Dashboard Tab (🏠 الرئيسية)
- ملخص الشهر الحالي (المصروف، المدفوع، المتأخر)
- طلبات معلقة
- رسائل بنكية غير مقروءة
- تنبيهات الميزانية

### Orders Tab (📦 الطلبات)
- قائمة الطلبات مع الفلترة
- إضافة طلب جديد
- تفاصيل الطلب
- الطلبات المتكررة
- الالتزامات الشهرية
- الخطة الأسبوعية

### SMS Tab (💳 الرسائل)
- صندوق الرسائل
- الرسائل البنكية المُفصلة
- ربط تلقائي بالطلبات
- إدارة البنوك

### Invoices Tab (🧾 الفواتير)
- قائمة الفواتير
- إنشاء فاتورة جديدة
- تصدير PDF

### Settings Tab (⚙️ المزيد)
- إعدادات التطبيق
- قفل التطبيق
- الت/themes والإعدادات

---

## 🔔 جدول التنبيهات

| النوع | التوقيت | الوصف |
|-------|---------|-------|
| `overdue_orders` | يومياً 9 ص | تذكير بالطلبات المتأخرة |
| `budget_alerts` | لحظي | تحذير 80% و 100% من الميزانية |
| `sms_detected` | لحظي | إشعار رسائل بنكية جديدة |
| `recurring_reminders` | قبل يومين | تذكير طلبات متكررة |
| `weekly_summary` | أحد 9 ص | ملخص أسبوعي |

---

## 📄 الرخصة

MIT License - انظر ملف `LICENSE` للتفاصيل.

---

## 👨‍💻 المساهمة

1. Fork المشروع
2. أنشئ branch جديد (`git checkout -b feature/amazing`)
3. Commit التغييرات (`git commit -m 'Add amazing feature'`)
4. Push إلى Branch (`git push origin feature/amazing`)
5. أنشئ Pull Request

---

**تم إنشاء هذا التوثيق بتاريخ:** 2026-04-14
**الإصدار:** 1.0.0

> 📚 للحصول على توثيق مفصل لجميع الميزات والخدمات والشاشات، راجع [FEATURES.md](./FEATURES.md)