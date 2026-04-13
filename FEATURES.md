# Features & Services Documentation

## Table of Contents

1. [Features Overview](#1-features-overview)
2. [Routes & Navigation](#2-routes--navigation)
3. [State Management (BLoC/Cubit)](#3-state-management-bloccubit)
4. [Services](#4-services)
5. [Database Tables](#5-database-tables)
6. [Domain Repositories](#6-domain-repositories)

---

## 1. Features Overview

### 1.1 Dashboard
**Path:** `/dashboard`  
**Description:** الرئيسية - عرض ملخص المصاريف والالتزامات

**Pages:**
- `dashboard_page.dart` - الصفحة الرئيسية مع إحصائيات

---

### 1.2 Orders (الطلبات)
**Path:** `/orders`  
**Description:** إدارة الطلبات والفواتير

**Pages:**
| Page | Path | Description |
|------|------|-------------|
| `orders_page.dart` | `/orders` | قائمة الطلبات |
| `order_form_page.dart` | `/orders/new` | إنشاء طلب جديد |
| `order_detail_page.dart` | `/orders/:id` | تفاصيل الطلب |
| `monthly_commitments_page.dart` | `/orders/commitments` | الالتزامات الشهرية |
| `weekly_plan_page.dart` | `/orders/weekly` | الخطة الأسبوعية |
| `recurring_orders_page.dart` | `/orders/recurring` | الطلبات المتكررة |

---

### 1.3 Invoices (الفواتير)
**Path:** `/invoices`  
**Description:** إدارة الفواتير PDF

**Pages:**
| Page | Path | Description |
|------|------|-------------|
| `invoices_page.dart` | `/invoices` | قائمة الفواتير |
| `pdf_preview_page.dart` | `/invoices/preview` | معاينة PDF |

---

### 1.4 SMS Tracker (تتبع الرسائل)
**Path:** `/sms`  
**Description:** قراءة رسائل البنوك وربطها بالطلبات

**Pages:**
| Page | Path | Description |
|------|------|-------------|
| `sms_inbox_page.dart` | `/sms` | صندوق الرسائل |
| `sms_detail_page.dart` | `/sms/:id` | تفاصيل الرسالة |
| `smart_linking_page.dart` | `/auto-link` | الربط الذكي |
| `bank_management_page.dart` | `/banks` | إدارة البنوك |

---

### 1.5 Reports (التقارير)
**Path:** `/reports`  
**Description:** تقارير مالية ومخططات

**Pages:**
| Page | Path | Description |
|------|------|-------------|
| `reports_page.dart` | `/reports` | صفحة التقارير |

---

### 1.6 Settings (الإعدادات)
**Path:** `/settings`  
**Description:** إعدادات التطبيق

**Pages:**
| Page | Path | Description |
|------|------|-------------|
| `settings_page.dart` | `/settings` | إعدادات عامة |
| `search_page.dart` | `/search` | البحث |

---

### 1.7 Onboarding (التعريف بالتطبيق)
**Path:** `/onboarding`  
**Description:** تجربة المستخدم الأولى

**Pages:**
| Page | Path | Description |
|------|------|-------------|
| `onboarding_page.dart` | `/onboarding` | صفحة البداية |
| `sms_permissions_page.dart` | `/onboarding/permissions` | إذن الرسائل |
| `notification_permissions_page.dart` | `/onboarding/notifications` | إذن الإشعارات |
| `security_lock_page.dart` | `/onboarding/security` | قفل التطبيق |
| `plan_selection_page.dart` | `/plans` | اختيار الباقة |

---

### 1.8 Notifications (الإشعارات)
**Path:** `/notifications`  
**Description:** إدارة الإشعارات

**Pages:**
| Page | Path | Description |
|------|------|-------------|
| `notifications_page.dart` | `/notifications` | صفحة الإشعارات |

---

### 1.9 Family Transfers (تحويلات الأهل)
**Path:** `/family-transfers`  
**Description:** تتبع تحويلات الأهل

**Pages:**
| Page | Path | Description |
|------|------|-------------|
| `family_transfers_page.dart` | `/family-transfers` | صفحة التحويلات |

---

### 1.10 Recurring Commitments (الالتزامات المتكررة)
**Path:** `/recurring-commitments`  
**Description:** إدارة الالتزامات المتكررة

**Pages:**
| Page | Path | Description |
|------|------|-------------|
| `recurring_commitments_page.dart` | `/recurring-commitments` | صفحة الالتزامات |

---

### 1.11 Savings Goals (أهداف الادخار)
**Path:** `/savings-goals`  
**Description:** إدارة أهداف الادخار

**Pages:**
| Page | Path | Description |
|------|------|-------------|
| `savings_goals_page.dart` | `/savings-goals` | صفحة الأهداف |

---

### 1.12 Salary Report (تقرير الراتب)
**Path:** `/salary-report`  
**Description:** تقرير الراتب الشهري والصافي

**Pages:**
| Page | Path | Description |
|------|------|-------------|
| `salary_report_page.dart` | `/salary-report` | صفحة التقرير |

---

### 1.13 Invoice Generator (منشئ الفواتير)
**Path:** `/create-invoice`  
**Description:** إنشاء فواتير PDF

**Pages:**
| Page | Path | Description |
|------|------|-------------|
| `invoice_generator_page.dart` | `/create-invoice` | صفحة الإنشاء |

---

### 1.14 App Lock (قفل التطبيق)
**Path:** `/app-lock`, `/lock`  
**Description:** قفل التطبيق بالبصمة

**Pages:**
| Page | Path | Description |
|------|------|-------------|
| `app_lock_settings_page.dart` | `/app-lock` | إعدادات القفل |
| `lock_screen_page.dart` | `/lock` | شاشة القفل |

---

## 2. Routes & Navigation

### 2.1 All Routes

```
Routes:
├── /onboarding                    → OnboardingPage
├── /onboarding/permissions         → SmsPermissionsPage
├── /onboarding/notifications      → NotificationPermissionsPage
├── /onboarding/security           → SecurityLockPage
├── /search                        → SearchPage
├── /notifications                 → NotificationsPage
├── /plans                         → PlanSelectionPage
│
├── /dashboard                     → DashboardPage (Shell)
├── /orders                        → OrdersPage (Shell)
│   ├── /orders/new                → OrderFormPage
│   ├── /orders/:id                → OrderDetailPage
│   └── /orders/:id/edit           → OrderFormPage
├── /orders/commitments            → MonthlyCommitmentsPage (Shell)
├── /orders/weekly                 → WeeklyPlanPage (Shell)
├── /orders/recurring             → RecurringOrdersPage (Shell)
├── /invoices                      → InvoicesPage (Shell)
├── /reports                       → ReportsPage (Shell)
├── /sms                           → SmsInboxPage (Shell)
│   └── /sms/:id                   → SmsDetailPage
├── /settings                      → SettingsPage (Shell)
├── /family-transfers              → FamilyTransfersPage (Shell)
├── /recurring-commitments         → RecurringCommitmentsPage (Shell)
├── /savings-goals                 → SavingsGoalsPage (Shell)
├── /salary-report                 → SalaryReportPage (Shell)
├── /app-lock                     → AppLockSettingsPage (Shell)
│
├── /banks                        → BankManagementPage (Root)
├── /auto-link                    → SmartLinkingPage (Root)
├── /create-invoice               → InvoiceGeneratorPage (Root)
└── /lock                         → LockScreenPage (Root)
```

### 2.2 Navigation Shell

التطبيق يستخدم `ShellRoute` للتنقل بين الصفحات الرئيسية:

```dart
_destinations = [
  (path: '/dashboard', icon: Icons.dashboard, label: 'الرئيسية'),
  (path: '/orders', icon: Icons.receipt_long, label: 'الطلبات'),
  (path: '/sms', icon: Icons.sms, label: 'الرسائل'),
  (path: '/invoices', icon: Icons.description, label: 'الفواتير'),
  (path: '/settings', icon: Icons.settings, label: 'المزيد'),
];
```

---

## 3. State Management (BLoC/Cubit)

### 3.1 BLoCs

| BLoC | File | Description |
|------|------|-------------|
| `OrdersBloc` | `orders_bloc.dart` | إدارة الطلبات |
| `SmsTrackerBloc` | `sms_tracker_bloc.dart` | تتبع الرسائل |

### 3.2 Cubits

| Cubit | File | Description |
|-------|------|-------------|
| `CategoryCubit` | `category_cubit.dart` | إدارة الفئات |
| `InvoiceCubit` | `invoice_cubit.dart` | إدارة الفواتير |
| `InvoiceGeneratorCubit` | `invoice_generator_cubit.dart` | إنشاء الفواتير |
| `PlanCubit` | `plan_cubit.dart` | إدارة الباقات |
| `ReportCubit` | `report_cubit.dart` | التقارير |
| `ThemeCubit` | `theme_cubit.dart` | ثيم التطبيق |
| `FamilyTransfersCubit` | `family_transfers_cubit.dart` | تحويلات الأهل |
| `RecurringCommitmentsCubit` | `recurring_commitments_cubit.dart` | الالتزامات المتكررة |
| `SavingsGoalsCubit` | `savings_goals_cubit.dart` | أهداف الادخار |
| `SalaryReportCubit` | `salary_report_cubit.dart` | تقرير الراتب |
| `AppLockCubit` | `app_lock_cubit.dart` | قفل التطبيق |
| `OrderFormCubit` | `order_form_cubit.dart` | نموذج الطلب |

---

## 4. Services

### 4.1 Core Services

| Service | File | Description |
|---------|------|-------------|
| `NotificationService` | `notification_service.dart` | خدمة الإشعارات |
| `SmsAutoLinkService` | `sms_auto_link_service.dart` | ربط SMS بالطلبات |
| `DataClearService` | `data_clear_service.dart` | تنظيف البيانات |

### 4.2 Platform Services

| Service | File | Description |
|---------|------|-------------|
| `BiometricService` | `biometric/biometric_service.dart` | الواجهة |
| `AndroidBiometricService` | `biometric/android_biometric_service.dart` | البصمة |
| `SmsInboxService` | `sms_inbox_service.dart` | قراءة الرسائل |
| `SmsListenerService` | `sms_listener_service.dart` | الاستماع للرسائل |
| `SmsPermissionService` | `sms_permission_service.dart` | أذونات SMS |
| `TelephonySmsService` | `telephony_sms_service.dart` | خدمة الهاتف |

### 4.3 Feature Services

| Service | File | Description |
|---------|------|-------------|
| `InvoicePdfService` | `invoices/data/services/invoice_pdf_service.dart` | إنشاء PDF |
| `BudgetMonitorService` | `reports/data/services/budget_monitor_service.dart` | مراقبة الميزانية |
| `OrderLinkingService` | `orders/data/services/order_linking_service.dart` | ربط الطلبات |

---

## 5. Database Tables

### 5.1 Drift Tables

| Table | File | Description |
|-------|------|-------------|
| `OrdersTable` | `orders_table.dart` | الطلبات |
| `InvoicesTable` | `invoices_table.dart` | الفواتير |
| `SmsRecordsTable` | `sms_records_table.dart` | سجلات الرسائل |
| `CategoriesTable` | `categories_table.dart` | الفئات |
| `UserPlansTable` | `user_plans_table.dart` | خطط المستخدم |
| `RecurringCommitmentsTable` | `recurring_commitments_table.dart` | التزامات متكررة |
| `FamilyTransfersTable` | `family_transfers_table.dart` | تحويلات الأهل |
| `SavingsGoalsTable` | `savings_goals_table.dart` | أهداف الادخار |

### 5.2 DAOs

| DAO | Table | Methods |
|-----|-------|---------|
| `OrdersDao` | OrdersTable | getAll, getById, getByMonth, insert, update, delete |
| `InvoicesDao` | InvoicesTable | getAll, getById, insert, update |
| `SmsDao` | SmsRecordsTable | getAll, getByBank, getUnlinked, link |
| `CategoriesDao` | CategoriesTable | getAll, getById, insert, update |
| `PlansDao` | UserPlansTable | getActive, setActive |
| `ReportDao` | ReportDao | تقارير مجمعة |
| `FamilyTransfersDao` | FamilyTransfersTable | getAll, getByYear, insert, delete |
| `RecurringCommitmentsDao` | RecurringCommitmentsTable | getAll, getActive, insert, update |
| `SavingsGoalsDao` | SavingsGoalsTable | getAll, getActive, addSavings, withdraw |

---

## 6. Domain Repositories

### 6.1 Interfaces

| Repository | File |
|-----------|------|
| `AppLockRepository` | `app_lock/domain/repositories/app_lock_repository.dart` |
| `CategoryRepository` | `categories/domain/repositories/category_repository.dart` |
| `InvoiceRepository` | `invoices/domain/repositories/invoice_repository.dart` |
| `OrderRepository` | `orders/domain/repositories/order_repository.dart` |
| `PlanRepository` | `plans/domain/repositories/plan_repository.dart` |
| `ReportRepository` | `reports/domain/repositories/report_repository.dart` |
| `SettingsRepository` | `settings/domain/repositories/settings_repository.dart` |
| `SmsRepository` | `sms_tracker/domain/repositories/sms_repository.dart` |

### 6.2 Implementations

| Implementation | File |
|---------------|------|
| `AppLockRepositoryImpl` | `app_lock/data/repositories/app_lock_repository_impl.dart` |
| `CategoryRepositoryImpl` | `categories/data/repositories/category_repository_impl.dart` |
| `InvoiceRepositoryImpl` | `invoices/data/repositories/invoice_repository_impl.dart` |
| `OrderRepositoryImpl` | `orders/data/repositories/order_repository_impl.dart` |
| `PlanRepositoryImpl` | `plans/data/repositories/plan_repository_impl.dart` |
| `ReportRepositoryImpl` | `reports/data/repositories/report_repository_impl.dart` |
| `SettingsRepositoryImpl` | `settings/data/repositories/settings_repository_impl.dart` |
| `SmsRepositoryImpl` | `sms_tracker/data/repositories/sms_repository_impl.dart` |

---

## 7. Dependency Injection

### 7.1 Modules

| Module | File | Description |
|--------|------|-------------|
| `DatabaseModule` | `di/database_module.dart` | قواعد البيانات والـ DAOs |
| `ServicesModule` | `di/services_module.dart` | الخدمات الأساسية |
| `SharedPrefsModule` | `di/shared_prefs_module.dart` | SharedPreferences |

### 7.2 Registration

جميع الخدمات مسجلة في `injection.config.dart` باستخدام `get_it` و `injectable`.

---

## 8. Design System

### 8.1 Colors

| Color | Hex | Usage |
|-------|-----|-------|
| `primary` | #00897B | اللون الرئيسي |
| `primaryLight` | #4DB6AC | فاتح |
| `primaryDark` | #00695C | غامق |
| `secondary` | #FFA726 | لون ثانوي |
| `success` | #388E3C | نجاح |
| `error` | #D32F2F | خطأ |
| `warning` | #F9A825 | تحذير |
| `info` | #1976D2 | معلومات |

### 8.2 Icons Usage

| Feature | Icon |
|---------|------|
| Dashboard | `Icons.dashboard` |
| Orders | `Icons.receipt_long` |
| SMS | `Icons.sms` |
| Invoices | `Icons.description` |
| Settings | `Icons.settings` |
| Family | `Icons.family_restroom` |
| Savings | `Icons.savings` |
| Lock | `Icons.lock` |
| Fingerprint | `Icons.fingerprint` |

---

## 9. Permissions

### 9.1 Android Permissions

```xml
<!-- SMS -->
<uses-permission android:name="android.permission.READ_SMS"/>
<uses-permission android:name="android.permission.RECEIVE_SMS"/>

<!-- Phone -->
<uses-permission android:name="android.permission.READ_CONTACTS"/>
<uses-permission android:name="android.permission.READ_PHONE_NUMBERS"/>

<!-- Notifications -->
<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>

<!-- Biometric -->
<uses-permission android:name="android.permission.USE_BIOMETRIC"/>
<uses-permission android:name="android.permission.USE_FINGERPRINT"/>

<!-- Notifications -->
<uses-permission android:name="android.permission.VIBRATE"/>
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED"/>
<uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM"/>
<uses-permission android:name="android.permission.USE_EXACT_ALARM"/>
```

---

## 10. Packages Used

| Package | Version | Purpose |
|---------|---------|---------|
| `flutter_bloc` | ^9.1.0 | State Management |
| `drift` | ^2.22.1 | Database |
| `go_router` | ^14.6.3 | Navigation |
| `get_it` | ^8.0.3 | DI |
| `injectable` | ^2.5.0 | DI Code Generation |
| `awesome_notifications` | ^0.11.0 | Notifications |
| `pdf` | ^3.11.3 | PDF Generation |
| `printing` | ^5.13.4 | PDF Printing |
| `local_auth` | ^2.3.0 | Biometric Auth |
| `permission_handler` | ^11.4.0 | Permissions |
| `fl_chart` | ^0.70.0 | Charts |
| `share_plus` | ^10.1.2 | Sharing |
| `intl` | ^0.20.0 | Localization |

---

## 11. Architecture

```
lib/
├── app/
│   ├── di/                    # Dependency Injection
│   ├── router/                # Navigation
│   └── main.dart
├── core/
│   ├── design_system/         # UI Components
│   ├── platform/              # Platform Services
│   ├── services/               # Core Services
│   └── constants/             # Constants
├── database/
│   ├── tables/                # Drift Tables
│   ├── daos/                  # Data Access Objects
│   └── app_database.dart
└── features/
    ├── app_lock/
    ├── categories/
    ├── dashboard/
    ├── family_transfers/
    ├── invoice_generator/
    ├── invoices/
    ├── notifications/
    ├── onboarding/
    ├── orders/
    ├── plans/
    ├── reports/
    ├── recurring_commitments/
    ├── salary_report/
    ├── savings_goals/
    ├── search/
    ├── settings/
    └── sms_tracker/
```

---

## 12. Quick Reference

### Route Navigation
```dart
context.go('/dashboard');           // Navigate
context.go('/orders/${order.id}'); // With params
```

### State Access
```dart
context.read<OrdersBloc>();         // Read BLoC
context.watch<ThemeCubit>();        // Watch Cubit
context.read<ThemeCubit>().state;  // Access state
```

### DI Access
```dart
getIt<OrdersDao>();                // Get service
getIt<SharedPreferences>();        // Get prefs
```

---

*Last Updated: April 2026*
