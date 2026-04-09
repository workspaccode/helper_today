<img src="https://r2cdn.perplexity.ai/pplx-full-logo-primary-dark%402x.png" style="height:64px;margin-right:32px"/>

# ---

description: plan-phase-1
auto_execution_mode: 2
---

## الهدف

تحويل مشروع Flutter الحالي (`helper_today`) إلى نظام متكامل لإدارة الطلبات والفواتير مع قراءة ذكية لرسائل البنوك السعودية، خطتين للمستخدم (عادية / مغترب)، وتصدير PDF احترافي — باستخدام Clean Architecture مع BLoC.

---

## القرارات المعمارية

| القرار | الاختيار | السبب |
| :-- | :-- | :-- |
| **قاعدة البيانات** | `drift` | علاقي + JOINs + migrations + reactive streams |
| **قراءة SMS** | `telephony` | sync inbox + streaming listener + Android-only graceful degradation |
| **State Management** | `flutter_bloc` + `freezed` | UDF صارم + immutable states |
| **PDF** | `pdf` + `printing` | توليد + مشاركة |
| **الرسوم البيانية** | `fl_chart` | متطلب |
| **Navigation** | `go_router` | Shell tabs + deep links + onboarding gate |
| **DI** | `get_it` + `injectable` | service locator |
| **Localization** | `flutter_localizations` + `intl` + ARB | AR/EN |
| **Models** | `freezed` + `equatable` | immutable + copyWith + pattern matching |


---

## هيكل المشروع الكامل

```
lib/
├── app/
│   ├── app.dart
│   ├── di/
│   │   ├── injection.dart
│   │   └── injection.config.dart          ← auto-generated
│   ├── router/
│   │   ├── app_router.dart
│   │   └── route_guards.dart
│   └── observers/
│       ├── app_bloc_observer.dart
│       └── app_lifecycle_observer.dart
│
├── core/
│   ├── constants/
│   │   ├── app_constants.dart
│   │   └── bank_constants.dart            ← sender IDs map
│   ├── errors/
│   │   ├── failures.dart
│   │   └── exceptions.dart
│   ├── usecases/
│   │   └── usecase.dart                   ← abstract base
│   ├── platform/
│   │   ├── sms_permission_service.dart
│   │   ├── sms_listener_service.dart
│   │   ├── sms_inbox_service.dart
│   │   └── telephony_sms_service.dart     ← implementation
│   ├── design_system/
│   │   ├── tokens/
│   │   │   ├── app_colors.dart
│   │   │   ├── app_typography.dart
│   │   │   ├── app_spacing.dart
│   │   │   └── app_shadows.dart
│   │   ├── themes/
│   │   │   └── app_theme.dart
│   │   └── widgets/
│   │       ├── status_chip.dart
│   │       ├── bottom_sheet_handle.dart
│   │       └── currency_display.dart
│   └── utils/
│       └── sms_parser/
│           ├── sms_parser.dart
│           ├── sms_normalizer.dart
│           ├── bank_patterns/
│           │   ├── alrajhi_patterns.dart
│           │   ├── snb_patterns.dart
│           │   ├── bsf_patterns.dart
│           │   ├── alinma_patterns.dart
│           │   └── sabb_patterns.dart
│           └── models/
│               └── parsed_sms.dart
│
├── database/
│   ├── app_database.dart                  ← Drift DB class
│   ├── tables/
│   │   ├── orders_table.dart
│   │   ├── invoices_table.dart
│   │   ├── sms_records_table.dart
│   │   ├── categories_table.dart
│   │   └── user_plans_table.dart
│   └── daos/
│       ├── orders_dao.dart
│       ├── invoices_dao.dart
│       ├── sms_dao.dart
│       ├── categories_dao.dart
│       ├── plans_dao.dart
│       └── report_dao.dart
│
├── features/
│   ├── plans/
│   │   ├── domain/
│   │   │   ├── entities/user_plan_entity.dart
│   │   │   ├── repositories/plan_repository.dart
│   │   │   └── usecases/
│   │   │       ├── get_active_plan.dart
│   │   │       └── switch_plan.dart
│   │   ├── data/
│   │   │   ├── models/user_plan_model.dart
│   │   │   └── repositories/plan_repository_impl.dart
│   │   └── presentation/
│   │       ├── cubit/plan_cubit.dart
│   │       └── pages/plan_selection_page.dart
│   │
│   ├── orders/
│   │   ├── domain/
│   │   │   ├── entities/order_entity.dart
│   │   │   ├── repositories/order_repository.dart
│   │   │   └── usecases/
│   │   │       ├── create_order.dart
│   │   │       ├── update_order.dart
│   │   │       ├── delete_order.dart
│   │   │       ├── get_orders.dart
│   │   │       ├── link_sms_to_order.dart
│   │   │       ├── update_order_status.dart
│   │   │       └── watch_overdue_orders.dart
│   │   ├── data/
│   │   │   ├── models/order_model.dart
│   │   │   ├── services/order_linking_service.dart
│   │   │   └── repositories/order_repository_impl.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── orders_bloc.dart
│   │       │   ├── orders_event.dart
│   │       │   └── orders_state.dart
│   │       ├── cubit/order_form_cubit.dart
│   │       └── pages/
│   │           ├── orders_page.dart
│   │           ├── order_detail_page.dart
│   │           └── order_form_page.dart
│   │
│   ├── sms_tracker/
│   │   ├── domain/
│   │   │   ├── entities/sms_record_entity.dart
│   │   │   ├── repositories/sms_repository.dart
│   │   │   └── usecases/
│   │   │       ├── sync_sms_inbox.dart
│   │   │       └── watch_unlinked_sms.dart
│   │   ├── data/
│   │   │   └── repositories/sms_repository_impl.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── sms_tracker_bloc.dart
│   │       │   ├── sms_tracker_event.dart
│   │       │   └── sms_tracker_state.dart
│   │       └── pages/
│   │           ├── sms_inbox_page.dart
│   │           └── sms_detail_page.dart
│   │
│   ├── invoices/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   ├── invoice_entity.dart
│   │   │   │   └── invoice_bundle.dart
│   │   │   ├── repositories/invoice_repository.dart
│   │   │   └── usecases/
│   │   │       ├── generate_invoice.dart
│   │   │       └── share_invoice.dart
│   │   ├── data/
│   │   │   ├── services/
│   │   │   │   ├── pdf_generator_service.dart
│   │   │   │   ├── invoice_composer_service.dart
│   │   │   │   └── share_service.dart
│   │   │   └── repositories/invoice_repository_impl.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── invoices_bloc.dart
│   │       │   └── invoices_state.dart
│   │       └── pages/
│   │           ├── invoices_page.dart
│   │           ├── invoice_archive_page.dart
│   │           └── invoice_detail_page.dart
│   │
│   ├── categories/
│   │   ├── domain/entities/category_entity.dart
│   │   ├── data/repositories/category_repository_impl.dart
│   │   └── presentation/
│   │       ├── cubit/category_cubit.dart
│   │       └── widgets/category_picker.dart
│   │
│   ├── reports/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   ├── dashboard_summary.dart
│   │   │   │   ├── monthly_summary.dart
│   │   │   │   ├── category_breakdown.dart
│   │   │   │   ├── expense_series.dart
│   │   │   │   └── budget_alert.dart
│   │   │   └── usecases/
│   │   │       ├── get_dashboard_summary.dart
│   │   │       └── watch_budget_alerts.dart
│   │   ├── data/
│   │   │   └── services/report_aggregation_service.dart
│   │   └── presentation/
│   │       ├── bloc/dashboard_bloc.dart
│   │       └── pages/
│   │           ├── dashboard_page.dart
│   │           └── reports_page.dart
│   │
│   └── settings/
│       ├── domain/entities/app_settings.dart
│       ├── data/repositories/settings_repository_impl.dart
│       └── presentation/
│           ├── cubit/settings_cubit.dart
│           └── pages/settings_page.dart
│
├── l10n/
│   ├── app_ar.arb
│   └── app_en.arb
│
└── main.dart
```


---

## قاعدة البيانات — Drift Schema

**جداول مع Referential Integrity:**

```
orders         → id, title, amount, currency(SAR), due_date, status(pending/paid/overdue/cancelled),
                 category_id→categories, sms_id→sms_records, plan_type(normal/expat), notes,
                 created_at, updated_at


invoices       → id, order_id→orders, pdf_path, created_at, sms_proof, total_amount, currency,
                 invoice_number(UNIQUE: INV-YYYYMM-0001)


sms_records    → id, sender, body, amount, received_at, bank_name, is_linked(false),
                 currency, reference_number, raw_hash(dedup), parse_status, matched_order_id


categories     → id, name, icon, color, monthly_limit, is_default, plan_type
                 [Seeded: Food, Transport, Shopping, Bills, Health, Others]


user_plans     → id, plan_type(normal/expat), monthly_budget, currency, start_date, is_active
```

**DAOs المتخصصة:**

- `orders_dao`: `watchOrdersByStatus`, `watchOverdueOrders`, `batchUpdateOverdue`
- `invoices_dao`: `getInvoicesByMonth(year, month)`, `watchMonthlyInvoices`
- `sms_dao`: `watchUnlinkedSms`, `findByHash`, `markLinked`
- `report_dao`: `getDashboardSummary`, `getMonthlyTrend`, `getCategoryBreakdown`, `watchExpenseSeries`

---

## محلل SMS — Pipeline

```
Raw SMS
  → Text Normalization (Arabic digits + whitespace + currency synonyms)
  → Sender Identification (BankConstants.senderIds map)
  → Bank-Specific Regex Patterns
  → Confidence Scoring
  → Auto-Link Suggestion (amount ± tolerance + status + currency + reference)
  → Persist SmsRecord (with raw_hash for dedup)
  → Notify / Auto-Link if confidence > threshold
```

**Regex أساسية:**

```dart
// مبلغ — SAR قبل الرقم
RegExp r'(?:SAR|ر\.س|ريال سعودي|SR)\s*([0-9]+(?:[\.,][0-9]{1,2})?)'


// مبلغ — الرقم قبل SAR (RTL)
RegExp r'([0-9]+(?:[\.,][0-9]{1,2})?)\s*(?:SAR|ر\.س|ريال)'


// رقم المرجع
RegExp r'(?:ref(?:erence)?|مرجع|المرجع|رقم العملية)[:#\s]*([A-Z0-9-]+)'


// الراجحي — شراء (عربي)
RegExp r'عملية شراء بمبلغ\s+([\d,]+\.?\d*)\s*(ريال|SAR)', unicode: true


// SNB — English
RegExp r'Amount:\s*SAR\s*([\d,]+\.?\d*)\s*.*?Merchant:\s*(.+?)(?:\s*Bal|$)', caseSensitive: false
```

**ملف لكل بنك:** `alrajhi_patterns.dart`, `snb_patterns.dart`, `bsf_patterns.dart`, `alinma_patterns.dart`, `sabb_patterns.dart`

---

## نظام التصميم (Design System Rules)

### Color Tokens — `lib/core/design_system/tokens/app_colors.dart`

| Token | Light | استخدام |
| :-- | :-- | :-- |
| `primary` | `#00897B` (Deep Teal) | أزرار رئيسية + FAB |
| `secondary` | `#FFA726` (Amber) | تنبيهات + attention |
| `statusPending` | `#FFA726` | Chip معلق |
| `statusPaid` | `#66BB6A` | Chip مدفوع |
| `statusOverdue` | `#EF5350` | Chip متأخر |
| `statusCancelled` | `#9E9E9E` | Chip ملغي |
| `budgetSafe` | `#66BB6A` | < 60% |
| `budgetCaution` | `#FFA726` | 60–80% |
| `budgetDanger` | `#EF5350` | > 80% |

### Typography

- **عربي (رئيسي):** Cairo أو Tajawal عبر `google_fonts`
- **إنجليزي (fallback):** Roboto / Inter
- `AppTheme.light(locale)` / `AppTheme.dark(locale)` يُعاد بناؤه عند تغيير اللغة


### Spacing Tokens — `AppSpacing`

```dart
xxs=2, xs=4, sm=8, md=12, base=16, lg=20, xl=24, xxl=32, xxxl=48
```


### Component Conventions

- **Cards:** Material Card, radius 16px, elevation 1
- **Status Chips:** Filled background + `StadiumBorder` + white text
- **Bottom Sheets:** radius 24px top + drag handle + max 70% height
- **CRITICAL RTL Rule:** `EdgeInsetsDirectional` + `AlignmentDirectional` حصراً — ممنوع استخدام `left`/`right`

---

## خطة التنفيذ — 5 مراحل

### المرحلة 1 — Core Foundation

- تعديل `pubspec.yaml` بجميع الحزم + الخطوط
- `main.dart`: DI init + `runApp`
- `app_theme.dart` + Design System Tokens
- `go_router` + Shell navigation + `NavigationCubit`
- Drift DB: جميع الجداول + migrations + seed categories
- Features: Plans + Categories + Orders (يدوي فقط)
- **Gate:** تشغيل `build_runner` بعد تعريف الجداول


### المرحلة 2 — SMS Integration

- `android/app/src/main/AndroidManifest.xml`: إضافة `READ_SMS` + `RECEIVE_SMS`
- `android/app/build.gradle.kts`: رفع `minSdk = 23`
- Platform services: `SmsPermissionService`, `SmsListenerService`, `SmsInboxService`
- `SmsParser` + normalizer + bank patterns (5 بنوك)
- `SmsTrackerBloc`: permission flow + inbox sync + streaming
- Auto-link logic مع confidence scoring
- iOS: graceful degradation + manual entry fallback


### المرحلة 3 — Invoices

- `PdfGeneratorService` + `InvoiceComposerService`
- `InvoiceRepository`: رقم فاتورة `INV-YYYYMM-0001` (sequential per month)
- Archive path: `/invoices/YYYY/MM/invoice_<id>.pdf`
- `ShareService`: WhatsApp/Email مع MIME `application/pdf`
- Auto-generate invoice عند ربط SMS بطلب مدفوع


### المرحلة 4 — Reports \& Notifications

- `ReportAggregationService`: SQL aggregations
- Dashboard charts: bar (7-day) + pie (categories) + line (trend) + budget progress
- Budget warnings: 80% (yellow) + 100% (red) notifications
- `flutter_local_notifications`: overdue reminders
- Expat mode: totals per currency + optional base-currency summary


### المرحلة 5 — Polish

- Onboarding: 3 steps (Welcome → Plan Selection → SMS Permission)
- Route guard لحماية app shell
- Dark Mode كامل
- Arabic/English localization عبر ARB files
- Accessibility + Play Store SMS policy justification

---

## استراتيجية التحقق

| الطبقة | الأداة | ما يُختبر |
| :-- | :-- | :-- |
| SMS Parser | `flutter_test` | كل pattern بنكي بـ 3+ أمثلة AR + EN |
| Use Cases | `mockito` | كل use case مع mocked repository |
| DAOs / Repositories | Drift in-memory DB | CRUD + JOINs + stream emission |
| BLoCs | `bloc_test` + `blocTest()` | كل state transition |
| Widgets | Golden tests | RTL/LTR + dark/light + order cards |
| Integration | Flutter integration tests | دورة حياة كاملة: SMS → parse → link → invoice |

**QA Matrix:** Arabic/English × Normal/Expat × SMS granted/denied × Dark/Light × Android API levels

---

## قيود هامة

- **iOS:** SMS auto-reading غير متاح — إظهار fallback يدوي
- **`build_runner`:** يُشغَّل بعد كل تغيير في schema أو entities قبل الكومبايل
- **SSOT Rule:** BLoCs لا تصل للـ DAOs مباشرة — فقط عبر Repositories
- **Play Store:** تبرير صلاحية `READ_SMS` + مسار import يدوي كـ fallback

---

## Traceability Map

| الخطوة | الملفات المستهدفة | التحقق |
| :-- | :-- | :-- |
| Phase 1 | `pubspec.yaml`, `main.dart`, `app_database.dart`, `*_table.dart`, `*_dao.dart`, plans/orders features | Unit tests DAOs + BLoC tests |
| Phase 2 | `AndroidManifest.xml`, `build.gradle.kts`, `sms_parser/`, `platform/`, `sms_tracker` feature | Parser regex tests + BLoC tests |
| Phase 3 | `pdf_generator_service.dart`, `invoice_composer_service.dart`, invoices feature | PDF generation integration test |
| Phase 4 | `report_dao.dart`, `report_aggregation_service.dart`, `dashboard_bloc.dart`, charts widgets | SQL aggregation tests + widget golden tests |
| Phase 5 | `app_theme.dart`, `l10n/`, onboarding pages, route guards | Full QA matrix |

محتاج برومبت كبير وحلو لتصميم الشاشات كامله بكل تفصيله

إليك البرومبت الشامل والمفصّل لتصميم جميع شاشات مشروعك:

***

# 🎨 المرجع الكامل لتصميم شاشات `helper_today`

## ══════════════════════════════════

## SYSTEM CONTEXT — اقرأ قبل كل شيء

```
أنت مصمم UI/UX خبير في تطبيقات Flutter العربية RTL.
المشروع: helper_today — تطبيق إدارة طلبات وفواتير مع قراءة SMS بنكية سعودية.
المستخدمون: مقيمون سعوديون + مغتربون في السعودية.
المنصة: Android أولاً (iOS graceful degradation).
اللغة الافتراضية: العربية (RTL) — مع دعم كامل للإنجليزية.
```


***

## 🎨 Design System — المرجع الإلزامي

### ألوان النظام

```dart
// Primary Palette
primary:        #00897B  // Deep Teal — أزرار رئيسية + FAB + AppBar
primaryLight:   #4DB6AC  // Teal 300 — hover + ripple
primaryDark:    #00695C  // Teal 800 — dark mode primary
secondary:      #FFA726  // Amber 400 — تنبيهات + badges
secondaryDark:  #E65100  // Deep Orange — إشعارات حرجة

// Status Colors
statusPending:  #FFA726  // Amber — معلق
statusPaid:     #66BB6A  // Green 400 — مدفوع  
statusOverdue:  #EF5350  // Red 400 — متأخر
statusCancelled:#9E9E9E  // Grey 500 — ملغي

// Budget Indicators
budgetSafe:     #66BB6A  // < 60%
budgetCaution:  #FFA726  // 60–80%
budgetDanger:   #EF5350  // > 80%

// Neutral
background:     #F5F7FA  // Light Grey background
surface:        #FFFFFF  // Cards + Sheets
surfaceDark:    #1E2022  // Dark mode surface
onSurface:      #212121  // Primary text
onSurfaceMuted: #757575  // Secondary text
divider:        #E0E0E0  // Dividers
```


### Typography

```dart
// Arabic: Cairo أو Tajawal (google_fonts)
// English fallback: Roboto / Inter
displayLarge:  Cairo, 28sp, Bold, letterSpacing: -0.5
headlineMedium:Cairo, 22sp, SemiBold
titleLarge:    Cairo, 18sp, SemiBold
titleMedium:   Cairo, 16sp, Medium
bodyLarge:     Cairo, 15sp, Regular
bodyMedium:    Cairo, 14sp, Regular
labelLarge:    Cairo, 13sp, Medium, letterSpacing: 0.4
caption:       Cairo, 12sp, Regular, color: onSurfaceMuted
```


### Spacing Tokens

```
xxs=2  xs=4  sm=8  md=12  base=16  lg=20  xl=24  xxl=32  xxxl=48
```


### Components القياسية

```
Card:          radius=16px, elevation=1, shadow: 0 2px 8px rgba(0,0,0,0.08)
StatusChip:    radius=StadiumBorder, padding: H-12/V-6, filled bg, white text, font=12sp Bold
BottomSheet:   radius top=24px, drag handle (40×4px, #E0E0E0, centered), maxHeight=70%
FAB:           Extended أو Standard, primary color, radius=16px
InputField:    OutlineInputBorder, radius=12px, filled: surface
AppBar:        elevation=0, backgroundColor=surface أو primary حسب الشاشة
NavBar:        BottomNavigationBar أو NavigationBar (Material3), 5 items
```


### RTL Rules — إلزامية

```
✅ EdgeInsetsDirectional.only(start: x, end: y)
✅ AlignmentDirectional.centerStart
✅ CrossAxisAlignment.start (في RTL = يمين)
✅ Icons.arrow_back → Icons.arrow_back_ios (auto-mirror في RTL)
✅ TextDirection.rtl محدد دائماً على root
❌ ممنوع: left/right في أي Padding أو Alignment
❌ ممنوع: hardcoded TextDirection.ltr في widgets الداخلية
```


***

## 📱 SCREEN 1 — Onboarding (3 Steps)

### المواصفات العامة

```
Navigation: PageView مع PageController
Indicator: custom dots (active=primary, inactive=divider, size: active=24×8 / inactive=8×8)
Skip Button: text button أعلى اليسار (في RTL = أعلى اليمين) — يختفي في Step 3
Background: gradient خفيف من #F5F7FA إلى #E0F2F1 (teal 50)
Transition: fadeThrough animation (300ms)
```


### Step 1 — Welcome / مرحباً

```
┌─────────────────────────────────┐
│  [تخطي]                         │  ← AppBar شفاف
├─────────────────────────────────┤
│                                 │
│     [Lottie Animation]          │  ← حجم 60% عرض الشاشة
│   (money transfer / wallet)     │  ← استخدم Lottie أو SVG illustration
│                                 │
│   ● ○ ○                         │  ← Dots indicator (وسط)
│                                 │
│   مرحباً بك في Helper Today     │  ← displayLarge, Bold, textCenter
│                                 │
│   تطبيق ذكي لإدارة طلباتك      │  ← bodyLarge, muted, textCenter
│   وتتبع مدفوعاتك البنكية        │
│   تلقائياً من رسائل SMS         │
│                                 │
│   ┌────────────────────────┐    │
│   │      التالي ←          │    │  ← ElevatedButton, primary, fullWidth
│   └────────────────────────┘    │
└─────────────────────────────────┘

Details:
- Animation: lottie_flutter package, looping أول 3 ثوانٍ ثم pause
- المسافة بين الـ illustration والـ dots: xxxl=48px
- المسافة بين العنوان والوصف: md=12px
- Button: height=52px, radius=14px, text: titleMedium Bold
- Bottom safe area padding: base=16px
```


### Step 2 — Plan Selection / اختر خطتك

```
┌─────────────────────────────────┐
│  [تخطي]              [• ● ○]   │
├─────────────────────────────────┤
│                                 │
│   اختر نوع حسابك               │  ← titleLarge, Bold
│   (يمكن تغييره لاحقاً)          │  ← caption, muted
│                                 │
│   ┌─────────────────────────┐   │
│   │  🏠  مقيم عادي          │   │  ← Card (radius=20)
│   │  ريال سعودي (SAR)       │   │  ← Selected: border=primary 2px
│   │  للاستخدام اليومي       │   │     Unselected: border=divider 1px
│   │  ✓ [check icon]         │   │  ← checkmark يظهر عند الاختيار
│   └─────────────────────────┘   │
│                                 │
│   ┌─────────────────────────┐   │
│   │  ✈️  مغترب               │   │
│   │  SAR + USD/EUR           │   │
│   │  تتبع العملات المتعددة   │   │
│   └─────────────────────────┘   │
│                                 │
│   [تخصيص الميزانية الشهرية]     │  ← TextField (اختياري)
│   ┌───────────────────────┐     │
│   │  0.00 ريال            │     │  ← suffix: "SAR", keyboardType: number
│   └───────────────────────┘     │
│                                 │
│   ┌────────────────────────┐    │
│   │      التالي ←          │    │
│   └────────────────────────┘    │
└─────────────────────────────────┘

Details:
- Card اختيار الخطة: width=full, padding=base=16px all sides
- Icon: 40×40px container، bg=primary.withOpacity(0.1)، radius=12px
- اسم الخطة: titleMedium Bold
- وصف الخطة: caption muted
- Animation عند الاختيار: AnimatedContainer (200ms) + checkmark FadeIn
- Budget field: يظهر بـ AnimatedOpacity عند اختيار أي خطة
```


### Step 3 — SMS Permission / صلاحية الرسائل

```
┌─────────────────────────────────┐
│                  [○ ○ ●]        │
├─────────────────────────────────┤
│                                 │
│        [SMS Illustration]       │  ← SVG/Lottie: phone + message bubbles
│                                 │
│   اقرأ رسائلك البنكية           │  ← titleLarge, Bold
│   تلقائياً                      │
│                                 │
│   ┌─────────────────────────┐   │
│   │  🔒 لماذا نحتاج هذا؟    │   │  ← Expandable Card
│   │  ─────────────────────  │   │
│   │  • نقرأ رسائل البنوك    │   │
│   │    السعودية فقط         │   │
│   │  • لا نرسل أي بيانات    │   │
│   │    لخوادم خارجية        │   │
│   │  • يعمل بالكامل محلياً  │   │
│   └─────────────────────────┘   │
│                                 │
│   ┌────────────────────────┐    │
│   │  📩 السماح بقراءة SMS  │    │  ← ElevatedButton primary
│   └────────────────────────┘    │
│                                 │
│   [تخطي — سأضيف يدوياً]        │  ← TextButton, muted color
│                                 │
└─────────────────────────────────┘

Details:
- Privacy card: background=#E8F5E9 (green 50), border=budgetSafe
- Bullet list: icon=Icons.check_circle, color=budgetSafe, size=16
- "السماح" زر: يفتح system permission dialog مباشرةً
- "تخطي": يحدد flag `smsPermissionSkipped=true` في SharedPreferences
- بعد القرار: Navigate إلى Dashboard مع Hero transition
```


***

## 📱 SCREEN 2 — Dashboard (الرئيسية)

```
المسار: /dashboard  
BLoC: DashboardBloc + PlanCubit
TabIndex: 0 في Shell Navigation
```


### Layout الكامل

```
┌─────────────────────────────────┐
│  [☰] Helper Today    [🔔][⚙️]  │  ← AppBar: bg=surface, no elevation
├─────────────────────────────────┤
│  ┌───────────────────────────┐  │
│  │ 👋 مرحباً، أحمد           │  ← greeting dynamic (صباح/مساء/ليل)
│  │ الخميس، 9 أبريل 2026     │  ← caption, muted
│  │ خطة: مقيم عادي 🏠        │  ← PlanChip صغير
│  └───────────────────────────┘  │
│                                 │
│  ── ملخص هذا الشهر ──           │  ← section header: labelLarge + divider
│                                 │
│  ┌──────────┐  ┌──────────┐    │
│  │ 📦 طلبات  │  │ ✅ مدفوع  │    │  ← 2-column grid
│  │    12    │  │ 8,500 ر  │    │    Card: radius=16, padding=base
│  │ هذا الشهر│  │ هذا الشهر│    │
│  └──────────┘  └──────────┘    │
│  ┌──────────┐  ┌──────────┐    │
│  │ ⏳ معلق   │  │ 🔴 متأخر  │    │
│  │     3    │  │     1    │    │
│  └──────────┘  └──────────┘    │
│                                 │
│  ── الميزانية الشهرية ──         │  ← section header
│                                 │
│  ┌───────────────────────────┐  │
│  │ 8,500 / 15,000 ريال       │  ← bodyLarge Bold / bodyMedium muted
│  │ ████████████░░░░░░░░ 57%  │  ← LinearProgressIndicator animated
│  │           آمن ✓           │  ← color=budgetSafe + label
│  └───────────────────────────┘  │
│                                 │
│  ── الإنفاق هذا الأسبوع ──       │  ← section header
│                                 │
│  ┌───────────────────────────┐  │
│  │  [BarChart - 7 أيام]      │  ← fl_chart BarChart
│  │  السبت..الجمعة            │  ← X-axis أيام
│  │  bars: primary color      │
│  └───────────────────────────┘  │
│                                 │
│  ── آخر الطلبات ──               │  ← section header + [عرض الكل →]
│                                 │
│  ┌───────────────────────────┐  │  ← OrderCard (compact)
│  │ 🛒 طلب سوبرماركت          │
│  │ 350.00 ريال  |  معلق 🟡  │
│  │ منذ يومين               │
│  └───────────────────────────┘  │
│  ┌───────────────────────────┐  │
│  │ 💊 صيدلية الدواء          │
│  │ 120.00 ريال  |  مدفوع ✅  │
│  │ أمس                      │
│  └───────────────────────────┘  │
│                                 │
│  ── رسائل SMS غير مرتبطة ──      │  ← يظهر فقط إذا count > 0
│                                 │
│  ┌───────────────────────────┐  │
│  │ 🔔 3 رسائل بنكية جديدة    │  ← Banner: bg=secondary.withOpacity(0.1)
│  │ انقر للربط مع الطلبات    │  ← border-right: 4px secondary (في RTL)
│  └───────────────────────────┘  │
│                                 │
│  [━━━━━━━━━━━━━━━━━━━━━━━━━━━]  │  ← BottomNavigationBar
│  🏠الرئيسية 📦الطلبات 📄SMS      │
│  🧾الفواتير 📊التقارير           │
└─────────────────────────────────┘

Details:
- AppBar actions: NotificationBadge (عدد unlinked SMS) + Settings icon
- Summary Cards: AnimatedCounter للأرقام (800ms curve: easeOut)
- Progress bar: AnimatedContainer، gradient من budgetSafe←budgetDanger بحسب النسبة
- BarChart: tooltip عند الضغط يُظهر: اليوم + المبلغ
- OrderCard compact: height=72px، swipe-to-action يمين/يسار (تفاصيل/دفع)
- SMS Banner: InkWell → navigates to SmsInboxPage
- Scroll: CustomScrollView مع SliverAppBar collapsing (optional)
```


***

## 📱 SCREEN 3 — Orders List (الطلبات)

```
المسار: /orders
BLoC: OrdersBloc
TabIndex: 1
```

```
┌─────────────────────────────────┐
│  الطلبات              [+] [🔍]  │  ← AppBar: title titleLarge + FAB icon
├─────────────────────────────────┤
│  ┌─────────────────────────┐   │
│  │ 🔍 ابحث في الطلبات...   │   │  ← SearchBar (Hero animation من icon)
│  └─────────────────────────┘   │
│                                 │
│  [الكل][معلق][مدفوع][متأخر][ملغي]  │  ← FilterChips: scrollable horizontal
│                                 │
│  ── أبريل 2026 (5 طلبات) ──     │  ← StickyHeader per month group
│                                 │
│  ┌───────────────────────────┐  │  ← OrderCard (Standard)
│  │ ● [CategoryIcon] [Status]│  │
│  │ عنوان الطلب               │  │
│  │ 1,200.00 ريال سعودي       │  │
│  │ تاريخ الاستحقاق: 15 أبريل│  │
│  │ 📎 مرتبط بـ SMS ✓         │  │  ← يظهر فقط إذا linked
│  └───────────────────────────┘  │
│  [Swipe Right → Mark Paid 💚]   │  ← Swipe actions
│  [Swipe Left  → Delete 🗑️]     │
│                                 │
│  ┌───────────────────────────┐  │  ← Overdue card (highlighted border)
│  │ 🔴 [border-start: 4px    │  │    border-inline-start: 4px statusOverdue
│  │ EF5350] طلب متأخر         │  │
│  │ 500.00 ريال  |  متأخر 3أيام  │
│  └───────────────────────────┘  │
│                                 │
│  ── مارس 2026 (3 طلبات) ──      │  ← collapsed by default, tap to expand
│                                 │
│            [+ إضافة طلب]        │  ← FAB Extended، primary، bottom-end
└─────────────────────────────────┘

OrderCard Standard — مواصفات تفصيلية:
- Container: Card radius=16, padding=base=16
- Row 1: CategoryIcon (32×32, bg=category.color.withOpacity(0.15)) + StatusChip (end-aligned)
- Row 2: عنوان الطلب — titleMedium Bold
- Row 3: المبلغ — titleMedium Bold primary color | التاريخ — caption muted
- Row 4: SMS badge (إذا linked): icon + "مرتبط" text، green، caption
- Overdue border: BoxDecoration، borderRadius + border فقط جهة start (RTL aware)
- Swipe: flutter_slidable أو custom Dismissible
  - Right: خلفية خضراء، "دفع" text + check icon
  - Left: خلفية حمراء، "حذف" text + delete icon

States:
┌── Loading ──┐  ShimmerEffect على 5 cards
┌── Empty ─────┐  illustration + "لا توجد طلبات بعد" + زر إضافة
┌── Error ─────┐  SnackBar أحمر أسفل الشاشة
```


***

## 📱 SCREEN 4 — Order Detail (تفاصيل الطلب)

```
المسار: /orders/:id
```

```
┌─────────────────────────────────┐
│  ← تفاصيل الطلب        [✏️][⋮]  │  ← back + edit + menu (حذف/إلغاء)
├─────────────────────────────────┤
│                                 │
│  ┌───────────────────────────┐  │  ← Hero Card (تبقى عند الانتقال)
│  │  [CategoryIcon Large 48]  │  │
│  │  طلب سوبرماركت العثيم     │  │  ← titleLarge Bold
│  │  ████ معلق                │  │  ← StatusChip large
│  │  1,200.00 ريال سعودي      │  │  ← displayLarge Bold primary
│  └───────────────────────────┘  │
│                                 │
│  ── معلومات الطلب ──             │
│                                 │
│  ┌───────────────────────────┐  │
│  │ 📅 تاريخ الإنشاء    │ 7 أبريل│
│  │ ⏰ تاريخ الاستحقاق  │ 15 أبريل│
│  │ 📂 الفئة            │ تسوق  │
│  │ 🗓️ نوع الخطة        │ مقيم  │
│  │ 📝 ملاحظات          │ عبارة │
│  └───────────────────────────┘  │
│                                 │
│  ── رسالة SMS المرتبطة ──        │  ← يظهر فقط إذا linked
│                                 │
│  ┌───────────────────────────┐  │
│  │ 🏦 الراجحي (ALRAJHI)      │  ← bankName Bold
│  │ "تم خصم 1,200.00 ريال..." │  ← SMS body، truncated 2 lines
│  │ 📅 7 أبريل 10:32 ص       │  ← received_at
│  │ [عرض الرسالة كاملة →]    │  ← TextButton
│  └───────────────────────────┘  │
│                                 │
│  ── الفاتورة ──                  │  ← يظهر إذا invoice موجود
│  ┌───────────────────────────┐  │
│  │ 📄 INV-202604-0003        │  ← invoice number
│  │ تم الإنشاء: 7 أبريل      │
│  │ [مشاركة PDF 📤] [عرض 👁️]  │
│  └───────────────────────────┘  │
│                                 │
│  ── الإجراءات ──                 │
│                                 │
│  ┌────────────────────────┐     │  ← إذا status=pending
│  │ ✅ تحديد كمدفوع         │     │  ← ElevatedButton primary fullWidth
│  └────────────────────────┘     │
│  ┌────────────────────────┐     │
│  │ 🔗 ربط برسالة SMS       │     │  ← OutlinedButton fullWidth
│  └────────────────────────┘     │
│  ┌────────────────────────┐     │
│  │ 🗑️ حذف الطلب           │     │  ← TextButton red (تأكيد Dialog)
│  └────────────────────────┘     │
└─────────────────────────────────┘

Details:
- Info rows: Row(mainAxisAlignment: spaceBetween) داخل Card
  - العنوان: bodyMedium muted، المحتوى: bodyMedium Bold
  - فاصل: Divider رفيع بين كل صف
- SMS Card: bg=#FFF8E1 (amber 50)، border=secondary
- "تحديد كمدفوع": Dialog تأكيد → على الموافقة: نشوء الفاتورة تلقائياً + SnackBar نجاح
- Hero animation: بطاقة الطلب تتوسع من قائمة الطلبات
```


***

## 📱 SCREEN 5 — Order Form (إضافة/تعديل طلب)

```
المسار: /orders/new | /orders/:id/edit
Cubit: OrderFormCubit
```

```
┌─────────────────────────────────┐
│  ← إضافة طلب جديد       [حفظ]  │  ← AppBar: زر حفظ أيقونة check
├─────────────────────────────────┤
│  (Scrollable Form)              │
│                                 │
│  عنوان الطلب *                  │  ← label أعلى الحقل
│  ┌───────────────────────────┐  │
│  │ مثال: طلب سوبرماركت...   │  │  ← TextFormField, autofocus=true
│  └───────────────────────────┘  │
│                                 │
│  المبلغ *                        │
│  ┌───────────────────┐  [SAR▼]  │  ← Row: amount field + currency dropdown
│  │ 0.00              │         │
│  └───────────────────┘         │
│                                 │
│  الفئة *                         │
│  ┌───────────────────────────┐  │
│  │ 🛒 تسوق                  ▼│  │  ← Dropdown opens CategoryPicker sheet
│  └───────────────────────────┘  │
│                                 │
│  تاريخ الاستحقاق                 │
│  ┌───────────────────────────┐  │
│  │ 📅 15 أبريل 2026          │  │  ← DatePicker
│  └───────────────────────────┘  │
│                                 │
│  الحالة                          │
│  [معلق●] [مدفوع○] [ملغي○]       │  ← RadioListTile أو SegmentedButton
│                                 │
│  نوع الخطة                       │
│  [مقيم●] [مغترب○]                │  ← يختار تلقائياً من PlanCubit
│                                 │
│  ملاحظات (اختياري)               │
│  ┌───────────────────────────┐  │
│  │                           │  │  ← maxLines=4
│  │                           │  │
│  └───────────────────────────┘  │
│                                 │
│  ┌────────────────────────┐    │
│  │  💾 حفظ الطلب           │    │  ← ElevatedButton primary, height=52
│  └────────────────────────┘    │
└─────────────────────────────────┘

Validation:
- عنوان الطلب: required, minLength=2, maxLength=100
- المبلغ: required, > 0, رقم صحيح، Arabic digits → convert to Latin
- الفئة: required
- عند الخطأ: border=statusOverdue + error text أسفل الحقل (عربي)

CategoryPicker BottomSheet:
┌─────────────────────────────────┐
│      ▬▬▬▬▬  (drag handle)       │
│  اختر فئة                        │
│                                 │
│  ┌────┐ ┌────┐ ┌────┐ ┌────┐   │  ← GridView(crossAxisCount=4)
│  │ 🍔 │ │ 🚗 │ │ 🛒 │ │ 📱 │   │
│  │ طعام│ │ نقل│ │تسوق│ │فواتير│  │
│  └────┘ └────┘ └────┘ └────┘   │
│  ┌────┐ ┌────┐ ┌────┐ ┌────┐   │
│  │ 💊 │ │ 📦 │ │ ➕ │       │   │
│  │ صحة │ │أخرى│ │جديد│       │   │
│  └────┘ └────┘ └────┘         │
└─────────────────────────────────┘
CategoryItem: 72×72px Card، icon 28px، اسم caption، selected: ring primary 2px
```


***

## 📱 SCREEN 6 — SMS Inbox (رسائل البنوك)

```
المسار: /sms
BLoC: SmsTrackerBloc
TabIndex: 2
```

```
┌─────────────────────────────────┐
│  رسائل البنوك        [🔄 مزامنة]│  ← مزامنة: تحديث inbox
├─────────────────────────────────┤
│                                 │
│  ┌───────────────────────────┐  │  ← Permission Banner (يظهر إذا لم تُمنح)
│  │ 🔒 يحتاج صلاحية SMS       │  │    bg=#FFF3E0, border=secondary
│  │ [السماح الآن]              │  │
│  └───────────────────────────┘  │
│                                 │
│  [الكل(12)] [غير مرتبط(3)] [مرتبط(9)]  │  ← FilterChip tabs
│                                 │
│  [البنك الراجحي▼] [هذا الشهر▼]  │  ← Filter row: bank + date range
│                                 │
│  ── 9 أبريل 2026 ──             │  ← Date separator
│                                 │
│  ┌───────────────────────────┐  │  ← SmsCard (Unlinked — orange border)
│  │ 🏦 الراجحي       10:32 ص  │  │
│  │ ━━━━━━━━━━━━━━━━━━━━━━━━━ │  │
│  │ "عملية شراء بمبلغ          │  │
│  │ 350.00 ريال..."            │  │  ← maxLines=2, truncated
│  │                            │  │
│  │ 💰 350.00 ريال  |  [ربط ↗]│  │  ← amount chip + link button
│  │ ⚡ ثقة: 92% ✨              │  │  ← confidence badge
│  └───────────────────────────┘  │
│  [border-start: 4px secondary]  │
│                                 │
│  ┌───────────────────────────┐  │  ← SmsCard (Linked — green border)
│  │ 🏦 SNB              أمس    │  │
│  │ "Amount: SAR 1,200..."    │  │
│  │ 💰 1,200 ريال  |  ✅ مرتبط│  │
│  │ → طلب سوبرماركت           │  │  ← linked order name
│  └───────────────────────────┘  │
│                                 │
└─────────────────────────────────┘

SmsCard مواصفات:
- Header row: bank icon (24×24, بانك لوجو أو أحرف أولى) + bankName Bold + timestamp
- Body: SMS text truncated 2 lines، bodyMedium، onSurface
- Footer row: amount chip (bg=primary.10, text=primary) + action button
- Confidence: LinearProgressIndicator أفقي صغير (4px height) + نسبة مئوية
  - 80%+: budgetSafe color
  - 60–80%: budgetCaution
  - <60%: budgetDanger
- Tap: Navigate to SmsDetailPage

LinkSmsBottomSheet (عند ضغط "ربط"):
┌─────────────────────────────────┐
│  ▬▬▬▬▬                          │
│  ربط الرسالة بطلب               │  ← titleMedium Bold
│  💰 350.00 ريال — الراجحي        │  ← subtitle
│                                 │
│  مقترحات ذكية:                  │  ← section إذا وجد suggestions
│  ┌───────────────────────────┐  │
│  │ ⭐ طلب سوبرماركت  350ريال │  │  ← SuggestedOrderCard
│  │ ثقة: 94%  [ربط الآن ✓]   │  │
│  └───────────────────────────┘  │
│                                 │
│  أو اختر طلباً يدوياً:          │
│  ┌───────────────────────────┐  │
│  │ 🔍 ابحث في الطلبات        │  │
│  └───────────────────────────┘  │
│  [list of pending orders]       │
└─────────────────────────────────┘
```


***

## 📱 SCREEN 7 — SMS Detail (تفاصيل رسالة SMS)

```
المسار: /sms/:id
```

```
┌─────────────────────────────────┐
│  ← تفاصيل الرسالة               │
├─────────────────────────────────┤
│                                 │
│  ┌───────────────────────────┐  │  ← Bank Header Card
│  │   [Bank Logo / Initials]  │  │    bg=primary.withOpacity(0.05)
│  │   بنك الراجحي             │  │
│  │   ALRAJHI-BANK            │  │
│  └───────────────────────────┘  │
│                                 │
│  ── تفاصيل التحليل ──            │
│  ┌───────────────────────────┐  │
│  │ المبلغ      │ 350.00 ريال │  │
│  │ العملة      │ SAR         │  │
│  │ رقم المرجع │ TXN-48291   │  │
│  │ نوع العملية │ شراء        │  │
│  │ التاريخ     │ 9 أبريل     │  │
│  │ الوقت       │ 10:32 ص    │  │
│  │ دقة التحليل │ ████░ 92%  │  │
│  │ حالة الربط  │ غير مرتبط  │  │
│  └───────────────────────────┘  │
│                                 │
│  ── نص الرسالة الكامل ──         │
│                                 │
│  ┌───────────────────────────┐  │
│  │ عملية شراء بمبلغ           │  ← full SMS text
│  │ 350.00 ريال من حسابك       │  ← SelectableText (للنسخ)
│  │ رقم المرجع: TXN-48291     │  ← highlighted amounts/refs في لون primary
│  │ الرصيد المتبقي: 12,450.00 │
│  └───────────────────────────┘  │
│                                 │
│  ── الإجراءات ──                 │
│                                 │
│  ┌────────────────────────┐    │  ← إذا غير مرتبط
│  │ 🔗 ربط بطلب موجود       │    │  ← ElevatedButton primary
│  └────────────────────────┘    │
│  ┌────────────────────────┐    │
│  │ ➕ إنشاء طلب جديد       │    │  ← OutlinedButton (يملأ البيانات)
│  └────────────────────────┘    │
│  ┌────────────────────────┐    │
│  │ 🗑️ حذف من السجل         │    │  ← TextButton red
│  └────────────────────────┘    │
└─────────────────────────────────┘

Details:
- Highlighted text: RegExp على المبلغ والمرجع، لفهم RichText
  - مبلغ: background=primary.withOpacity(0.15)، bold
  - مرجع: background=secondary.withOpacity(0.15)
- "إنشاء طلب جديد": ينقل إلى OrderFormPage مع pre-filled: amount + bankName
```


***

## 📱 SCREEN 8 — Invoices List (الفواتير)

```
المسار: /invoices
BLoC: InvoicesBloc
TabIndex: 3
```

```
┌─────────────────────────────────┐
│  الفواتير                        │  ← AppBar
├─────────────────────────────────┤
│                                 │
│  ┌───────────────────────────┐  │  ← Month Selector (horizontal scroll)
│  │ [يناير][فبراير][مارس][●أبريل]│  │    ← active: primary chip
│  └───────────────────────────┘  │
│                                 │
│  ── أبريل 2026 ──                │
│  إجمالي: 9,850.00 ريال  │  4 فواتير  │
│                                 │
│  ┌───────────────────────────┐  │  ← InvoiceCard
│  │ 📄 INV-202604-0004         │  ← invoice number Bold
│  │ طلب سوبرماركت العثيم       │  ← order title
│  │ 1,200.00 ريال              │  ← amount
│  │ 7 أبريل 2026    [📤][👁️]   │  ← date + share + preview icons
│  └───────────────────────────┘  │
│                                 │
│  ┌───────────────────────────┐  │
│  │ 📄 INV-202604-0003         │
│  │ فاتورة الكهرباء            │
│  │ 450.00 ريال                │
│  │ 5 أبريل 2026    [📤][👁️]   │
│  └───────────────────────────┘  │
│                                 │
│  ── مارس 2026 ──                │  ← collapsed
│  ┌───────────────────────────┐  │
│  │ [▶] 5 فواتير — 6,200 ريال │  │  ← Expandable section
│  └───────────────────────────┘  │
└─────────────────────────────────┘

InvoiceCard مواصفات:
- Left border (RTL = start): 4px primary color
- invoice number: labelLarge Bold primary
- order title: bodyMedium Bold
- amount: titleMedium Bold
- Footer: caption muted date + IconButton share (24px) + preview (24px)
- Long press: context menu (مشاركة / عرض / حذف)

Month Selector:
- HorizontalScrollView من الأشهر المتاحة
- Active chip: bg=primary، white text
- Inactive: bg=surface، border=divider
- No data chip: opacity=0.5
```


***

## 📱 SCREEN 9 — Invoice Detail / PDF Preview

```
المسار: /invoices/:id
```

```
┌─────────────────────────────────┐
│  ← تفاصيل الفاتورة     [📤][🖨️]│
├─────────────────────────────────┤
│                                 │
│  ┌───────────────────────────┐  │  ← PDF Preview Container
│  │   ┌─────────────────────┐│  │    height=60% of screen
│  │   │   HELPER TODAY      ││  │    InteractiveViewer مع pinch-zoom
│  │   │   فاتورة رسمية       ││  │
│  │   │─────────────────────││  │
│  │   │ INV-202604-0004     ││  │
│  │   │ التاريخ: 7/4/2026   ││  │
│  │   │─────────────────────││  │
│  │   │ البند    المبلغ      ││  │
│  │   │ سوبرماركت 1,200 ريال││  │
│  │   │─────────────────────││  │
│  │   │ الإجمالي 1,200 ريال  ││  │
│  │   │ ختم: [إثبات SMS]    ││  │
│  │   └─────────────────────┘│  │
│  └───────────────────────────┘  │
│                                 │
│  ── معلومات الفاتورة ──          │
│  ┌───────────────────────────┐  │
│  │ رقم الفاتورة │ INV-202604-0004│
│  │ الطلب المرتبط│ سوبرماركت │
│  │ تاريخ الإصدار│ 7 أبريل   │
│  │ إثبات الدفع  │ رسالة SMS ✓│
│  └───────────────────────────┘  │
│                                 │
│  ┌────────────────────────┐    │
│  │ 📤 مشاركة عبر WhatsApp  │    │  ← ElevatedButton primary
│  └────────────────────────┘    │
│  ┌────────────────────────┐    │
│  │ 📧 إرسال بالبريد الإلكتروني│    │  ← OutlinedButton
│  └────────────────────────┘    │
│  ┌────────────────────────┐    │
│  │ 💾 حفظ في الجهاز       │    │  ← TextButton
│  └────────────────────────┘    │
└─────────────────────────────────┘
```


***

## 📱 SCREEN 10 — Reports (التقارير)

```
المسار: /reports
BLoC: DashboardBloc (shared)
TabIndex: 4
```

```
┌─────────────────────────────────┐
│  التقارير            [📅 الفترة]│
├─────────────────────────────────┤
│  (ScrollView)                   │
│                                 │
│  ┌───────────────────────────┐  │  ← Period Selector BottomSheet trigger
│  │ 📅 هذا الشهر ▼            │  │    Options: أسبوع/شهر/3 أشهر/سنة/مخصص
│  └───────────────────────────┘  │
│                                 │
│  ── ملخص الفترة ──               │
│                                 │
│  ┌──────────┐  ┌──────────┐    │
│  │ إجمالي   │  │ طلبات    │    │
│  │الإنفاق   │  │مكتملة    │    │
│  │12,350 ر  │  │  8 / 12  │    │
│  └──────────┘  └──────────┘    │
│  ┌──────────┐  ┌──────────┐    │
│  │ متوسط    │  │ أعلى فئة │    │
│  │ يومي     │  │  تسوق 🛒  │    │
│  │ 411 ر    │  │ 4,200 ر  │    │
│  └──────────┘  └──────────┘    │
│                                 │
│  ── توزيع الإنفاق (الفئات) ──   │  ← fl_chart PieChart
│                                 │
│  ┌───────────────────────────┐  │
│  │        [PieChart]         │  │  ← donut chart، center: إجمالي
│  │   ●تسوق 34% ●طعام 22%    │  │
│  │   ●فواتير 18% ●نقل 15%   │  │  ← Legend أسفل الرسم
│  │   ●صحة 7% ●أخرى 4%       │  │
│  └───────────────────────────┘  │
│                                 │
│  ── الاتجاه الشهري ──            │  ← fl_chart LineChart
│                                 │
│  ┌───────────────────────────┐  │
│  │         [LineChart]       │  │  ← آخر 6 أشهر
│  │    /\  /\                 │  │    gradient fill أسفل الخط
│  │   /  \/  \___             │  │    dots عند كل نقطة، tooltip
│  │ ينا فبر مار أبر           │  │
│  └───────────────────────────┘  │
│                                 │
│  ── توزيع حسب الفئة ──           │  ← قائمة تفصيلية
│                                 │
│  ┌───────────────────────────┐  │
│  │ 🛒 تسوق        4,200 ريال│  │
│  │ ████████████████░░░░ 34% │  │  ← LinearProgressIndicator مع لون الفئة
│  └───────────────────────────┘  │
│  ┌───────────────────────────┐  │
│  │ 🍔 طعام         2,716 ريال│  │
│  │ ███████████░░░░░░░░░ 22% │  │
│  └───────────────────────────┘  │
│  ... (باقي الفئات)              │
│                                 │
│  ── تنبيهات الميزانية ──         │  ← يظهر فقط إذا وجد تجاوز
│                                 │
│  ┌───────────────────────────┐  │
│  │ ⚠️ تجاوزت ميزانية التسوق   │  │  ← bg=secondary.withOpacity(0.1)
│  │ 4,200 / 3,000 ريال (140%) │  │    border=statusOverdue
│  └───────────────────────────┘  │
└─────────────────────────────────┘

Chart مواصفات (fl_chart):
PieChart:
- sections: fromCategory colors
- centerSpaceRadius: 60px
- sectionsSpace: 2
- radius: 80px
- titleStyle: hidden (use legend)
- pieTouchData: PieTouchData → show tooltip

LineChart:
- titlesData: left(amounts), bottom(months AR)
- gridData: FlGridData(show: true, dashed)
- lineBarsData: gradient stroke #00897B→#4DB6AC
- dotData: FlDotData(show: true, dot=6px)

BarChart (في Dashboard):
- BarChartGroupData per day
- color: primary
- backDrawRodData: bg=primary.withOpacity(0.1)
- touchTooltipData: amount + day name
```


***

## 📱 SCREEN 11 — Plan Selection Page (اختيار الخطة)

```
المسار: /plans  
Cubit: PlanCubit
```

```
┌─────────────────────────────────┐
│  ← خطة الاشتراك                │
├─────────────────────────────────┤
│                                 │
│  خطتك الحالية:                  │
│  ┌───────────────────────────┐  │  ← Active Plan Card
│  │  🏠 مقيم عادي              │  │    border=primary 2px, bg=teal.50
│  │  ██ نشطة منذ 1 أبريل 2026 │  │
│  │  ميزانية: 15,000 ريال/شهر │  │
│  └───────────────────────────┘  │
│                                 │
│  تغيير الخطة:                   │
│                                 │
│  ┌───────────────────────────┐  │
│  │  ✈️ خطة المغترب            │  │
│  │  ─────────────────────   │  │
│  │  ✅ تتبع SAR + USD + EUR  │  │
│  │  ✅ تقارير متعددة العملات  │  │
│  │  ✅ مقارنة تحويل العملة   │  │
│  │                           │  │
│  │  [التبديل لخطة مغترب]     │  │  ← Button (تأكيد Dialog أولاً)
│  └───────────────────────────┘  │
│                                 │
│  ── ميزانية شهرية ──             │
│  ┌───────────────────────────┐  │
│  │ 15,000 ريال               │  │  ← EditableTextField
│  └───────────────────────────┘  │
│  [حفظ التغييرات]               │
└─────────────────────────────────┘
```


***

## 📱 SCREEN 12 — Settings (الإعدادات)

```
المسار: /settings  
Cubit: SettingsCubit
```

```
┌─────────────────────────────────┐
│  ← الإعدادات                    │
├─────────────────────────────────┤
│  (ScrollView — grouped sections)│
│                                 │
│  ── الحساب ──                    │
│  ┌───────────────────────────┐  │
│  │ 👤 خطة الاستخدام          ▶│  │  ← ListTile → PlanPage
│  │ 💰 الميزانية الشهرية      ▶│  │
│  └───────────────────────────┘  │
│                                 │
│  ── رسائل SMS ──                 │
│  ┌───────────────────────────┐  │
│  │ 📩 قراءة SMS تلقائية     🔵│  │  ← SwitchListTile
│  │ 🔔 إشعار عند رسالة جديدة  🔵│  │
│  │ 🏦 البنوك المفعّلة         ▶│  │  ← BanksManagementPage
│  └───────────────────────────┘  │
│                                 │
│  ── المظهر واللغة ──             │
│  ┌───────────────────────────┐  │
│  │ 🌙 الوضع الليلي           🔵│  │  ← SwitchListTile
│  │ 🌐 اللغة              عربي▶│  │  ← [عربي / English]
│  │ 🔤 الخط                   ▶│  │  ← [Cairo / Tajawal]
│  └───────────────────────────┘  │
│                                 │
│  ── الإشعارات ──                 │
│  ┌───────────────────────────┐  │
│  │ ⏰ تذكير الطلبات المتأخرة  🔵│
│  │ 📊 ملخص أسبوعي            ⚪│
│  │ ⚠️ تجاوز الميزانية        🔵│
│  └───────────────────────────┘  │
│                                 │
│  ── البيانات ──                  │
│  ┌───────────────────────────┐  │
│  │ 💾 تصدير البيانات (JSON)  ▶│  │
│  │ 🗑️ مسح البيانات            │  │  ← red text, Destructive
│  └───────────────────────────┘  │
│                                 │
│  ── عن التطبيق ──                │
│  ┌───────────────────────────┐  │
│  │ ℹ️ الإصدار 1.0.0           │
│  │ 📜 سياسة الخصوصية         ▶│
│  │ ⭐ تقييم التطبيق           ▶│
│  └───────────────────────────┘  │
└─────────────────────────────────┘

Details:
- كل section: grouped في Card واحدة (radius=16)
- ListTile: contentPadding=EdgeInsetsDirectional.only(start:16,end:12)
- Destructive: لون أحمر statusOverdue + تأكيد AlertDialog
- SwitchListTile: trackColor=primary
```


***

## 🌙 Dark Mode — قواعد التحويل

```dart
// surface tokens في Dark Mode
background:  #121212
surface:     #1E2022
card:        #252829
onSurface:   #EFEFEF
onSurfaceMuted: #9E9E9E
divider:     #2C2C2C
primary:     #4DB6AC  // أفتح في الداكن
primaryContainer: #00695C

// Status colors — نفس القيم (readable على dark bg)
statusPending:  #FFB74D  // Amber 300
statusPaid:     #81C784  // Green 300
statusOverdue:  #EF9A9A  // Red 200
statusCancelled:#757575

// شرط التحويل في AppTheme:
AppTheme.dark(locale) يُنشئ ThemeData(brightness: Brightness.dark) مع colorScheme من الـ tokens أعلاه
```


***

## 🔄 Shared States — قواعد لجميع الشاشات

```
┌── Loading State ─────────────────────┐
│  ShimmerEffect على skeleton widgets  │
│  shimmer base: #E0E0E0               │
│  shimmer highlight: #F5F5F5          │
│  Shimmer duration: 1200ms            │
└──────────────────────────────────────┘

┌── Empty State ───────────────────────┐
│  Illustration (SVG) في المنتصف       │
│  عنوان: titleMedium Bold             │
│  وصف: bodyMedium muted               │
│  زر CTA: ElevatedButton primary      │
│  مثال: "لا توجد طلبات بعد"            │
│        "ابدأ بإضافة طلبك الأول"       │
└──────────────────────────────────────┘

┌── Error State ───────────────────────┐
│  SnackBar: bg=statusOverdue          │
│  icon=Icons.error_outline            │
│  action: "إعادة المحاولة"             │
│  duration: 4 ثوانٍ                   │
└──────────────────────────────────────┘

┌── Network/DB Loading ────────────────┐
│  LinearProgressIndicator أعلى Screen │
│  color=primary, minHeight=3px        │
└──────────────────────────────────────┘
```


***

## 🧭 Navigation Architecture

```
GoRouter Shell:
└── /                   → redirect → /dashboard أو /onboarding
    ├── /onboarding     → OnboardingPage (no shell)
    ├── /dashboard      → DashboardPage      [Tab 0]
    ├── /orders         → OrdersPage         [Tab 1]
    │   ├── /orders/new        → OrderFormPage
    │   ├── /orders/:id        → OrderDetailPage
    │   └── /orders/:id/edit   → OrderFormPage (prefilled)
    ├── /sms            → SmsInboxPage       [Tab 2]
    │   └── /sms/:id           → SmsDetailPage
    ├── /invoices       → InvoicesPage       [Tab 3]
    │   └── /invoices/:id      → InvoiceDetailPage
    ├── /reports        → ReportsPage        [Tab 4]
    └── /settings       → SettingsPage (no tab, from AppBar)
        └── /plans             → PlanSelectionPage

BottomNavigationBar Icons:
Tab 0: Icons.dashboard_outlined / Icons.dashboard (active)
Tab 1: Icons.shopping_bag_outlined / Icons.shopping_bag
Tab 2: Icons.sms_outlined / Icons.sms
Tab 3: Icons.receipt_long_outlined / Icons.receipt_long
Tab 4: Icons.bar_chart_outlined / Icons.bar_chart

Badge: Tab 2 (SMS) يُظهر رقم unlinked SMS > 0
```


***

## ♿ Accessibility Requirements

```
- Minimum touch target: 48×48px لكل عنصر تفاعلي
- semanticsLabel على كل Icon button (بالعربية)
- Contrast ratio: ≥ 4.5:1 للنصوص العادية, ≥ 3:1 للكبيرة
- ExcludeSemantics على الـ decorative elements
- MergeSemantics لربط Icon + Label في ListTile
- textScaler: الـ UI يتحمل textScale حتى 1.4 دون overflow
```


***

## 🎬 Animations Reference

```dart
// Page Transitions
FadeTransition:       onboarding steps  (300ms)
SharedAxisTransition: shell tabs        (250ms, horizontal)
FadeThrough:          order list items  (200ms)

// Micro Interactions
AnimatedCounter:      dashboard numbers (800ms, easeOut)
AnimatedSwitcher:     status chip change(300ms)
AnimatedContainer:    plan card select  (200ms)
Hero:                 order card→detail
SlideTransition:      bottom sheets     (built-in)
Lottie:               onboarding step 1 (loop 3s then pause)

// Shimmer Loading
shimmer_package:      all list items    (1200ms continuous)
```


***

**ملاحظة للـ AI:** عند تنفيذ أي شاشة من هذه القائمة، اتبع ترتيب الـ widgets من الأعلى للأسفل كما هو موضح، واستخدم **حصراً** الـ tokens المعرّفة في قسم Design System. لا تستخدم أي قيم hardcoded للألوان أو المسافات — كل شيء يرجع للـ `AppColors.*` و`AppSpacing.*`.

***

هذا البرومبت يغطي **14 شاشة كاملة** بكل حالاتها (loading/empty/error) ومواصفات كل widget وقواعد RTL والـ animations.[^1][^2]

## طريقة الاستخدام المثلى

يمكنك استخدام هذا البرومبت بأحد الأساليب التالية:

- **مع Claude / GPT:** أرسل قسم SYSTEM CONTEXT + Design System + الشاشة التي تريدها فقط — لا ترسل الملف كاملاً دفعةً واحدة
- **مع Cursor / Copilot:** ضعه في ملف `DESIGN_SPEC.md` في روت المشروع وأشر إليه بـ `@DESIGN_SPEC.md` عند طلب أي شاشة
- **كـ Figma Prompt:** أرسل قسم الشاشة + Color Tokens لأدوات مثل Figma AI أو Anima

هل تريد أن أبدأ بتوليد كود Flutter لشاشة معينة الآن؟
<span style="display:none">[^10][^11][^12][^13][^14][^15][^3][^4][^5][^6][^7][^8][^9]</span>

<div align="center">⁂</div>

[^1]: https://flutterlocalisation.com/blog/flutter-rtl-localization-guide

[^2]: https://leancode.co/blog/right-to-left-in-flutter-app

[^3]: https://docs.flutter.dev/app-architecture/guide

[^4]: https://github.com/gaurishankar007/Flutter-Clean-Architecture

[^5]: https://dev.to/marwamejri/flutter-clean-architecture-4-an-overview-project-structure-19jk

[^6]: https://blog.stackademic.com/flutter-clean-architecture-what-it-really-means-beyond-the-folder-structure-8e90fafc7be9

[^7]: https://docs.flutter.dev/app-architecture/case-study

[^8]: https://github.com/flutter/flutter/issues/42087

[^9]: https://www.youtube.com/watch?v=ELFORM9fmss

[^10]: https://proandroiddev.com/internationalization-flutter-app-arabic-rtl-fe99bfae696e

[^11]: https://docs.flutter.dev/app-architecture/concepts

[^12]: https://stackoverflow.com/questions/49850380/code-for-change-ui-to-arabic-mode-in-flutter-app

[^13]: https://atuoha.hashnode.dev/using-genui-in-flutter-to-build-dynamic-ai-driven-interfaces

[^14]: https://www.youtube.com/watch?v=pDGEmngCSTM

[^15]: https://www.youtube.com/watch?v=JWnG2yWk2Hc

