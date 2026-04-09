---
description: idea
auto_execution_mode: 2
---

@Flutter App Architecture @Design System Rules @Multi-Model Planner 
 
# خطة مشروع Flutter: تطبيق إدارة الطلبات والفواتير الذكي

## 🎯 الفكرة الكاملة للمشروع

التطبيق هو **نظام إدارة طلبات يومية وشهرية** يستطيع قراءة رسائل البنك تلقائياً وتحويلها لفواتير منظمة، مع دعم خطتين مختلفتين للمستخدم.

***

## 📦 الـ Packages المقترحة

| الغرض | Package | ملاحظة |
|-------|---------|--------|
| قراءة SMS | `android_sms_reader` | يدعم inbox + streaming + search  [pub](https://pub.dev/packages/android_sms_reader/versions/0.0.6) |
| قراءة SMS بديل | `telephony` (GitHub) | يدعم query + listen + filter  [github](https://github.com/shounakmulay/Telephony) |
| قاعدة البيانات | `drift` أو `isar` | أفضل من sqflite للمشاريع الكبيرة |
| إنشاء PDF | `pdf` + `printing` | لتصدير الفواتير |
| State Management | `flutter_bloc` | يتناسب مع Clean Architecture  [dev](https://dev.to/alaminkarno/building-a-scalable-folder-structure-in-flutter-using-clean-architecture-bloccubit-530c) |
| الرسوم البيانية | `fl_chart` | لإحصائيات الطلبات الشهرية |
| الإشعارات | `flutter_local_notifications` | تنبيهات الطلبات المتأخرة |
| مشاركة الفواتير | `share_plus` | مشاركة PDF للعميل |

***

## 🏗️ معمارية المشروع (Clean Architecture)

بناءً على Clean Architecture مع BLoC، تكون طبقات المشروع هكذا: [tsounguicodes](https://tsounguicodes.com/clean-architecture-for-flutter-developers-structuring-your-app-for-success/)

```
lib/
├── core/
│   ├── constants/
│   ├── errors/
│   ├── usecases/
│   └── utils/
│       └── sms_parser/       ← محلل رسائل البنك
├── features/
│   ├── auth/                 ← (اختياري: تسجيل دخول)
│   ├── orders/               ← إدارة الطلبات
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   └── usecases/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   └── repositories/
│   │   └── presentation/
│   │       ├── bloc/
│   │       └── pages/
│   ├── invoices/             ← الفواتير
│   ├── sms_tracker/          ← قراءة ومعالجة SMS
│   ├── plans/                ← خطة عادية / مغترب
│   └── reports/              ← التقارير الشهرية
└── main.dart
```

***

## 💡 اقتراحات المميزات الكاملة

### 🔷 الخطط (Plans)
- **خطة عادية**: إدارة الطلبات المحلية، متابعة المصروفات اليومية، فواتير بالريال السعودي
- **خطة مغترب**: دعم متعدد العملات، تحويلات بنكية، متابعة التحويلات من/إلى الخارج، حد شهري للمصروفات

### 🔷 إدارة الطلبات
- إنشاء طلب يدوي مع: الاسم، المبلغ، التاريخ، الحالة (معلق/مدفوع/متأخر)
- ربط الطلب برسالة SMS بنكية تلقائياً
- تصنيف الطلبات: إيجار، فواتير، طعام، تحويلات...
- تنبيه قبل موعد سداد الطلب بـ X أيام

### 🔷 نظام SMS الذكي ⭐
هذا أهم جزء في المشروع. `android_sms_reader` يدعم قراءة الـ SMS مع فلتر بالكلمات المفتاحية وstreaming للرسائل الجديدة: [pub](https://pub.dev/packages/android_sms_reader/versions/0.0.6)

```dart
// استقبال رسائل جديدة في الوقت الفعلي
SmsReader.observeIncomingMessages().listen((sms) {
  if (_isBankMessage(sms.address)) {
    final amount = _extractAmount(sms.body);
    _createInvoiceFromSms(sms, amount);
  }
});

// منطق تحديد رسائل البنك
bool _isBankMessage(String sender) {
  final bankSenders = ['AlRajhi', 'SNB', 'BSF', 'Alinma', 'SABB'];
  return bankSenders.any((b) => sender.contains(b));
}
```

- فلترة تلقائية لرسائل البنوك السعودية (الراجحي، الأهلي، إنما، ...)
- استخراج المبلغ والتاريخ والمرجع بـ **Regex**
- ربط الرسالة بالطلب الموجود إذا تطابق المبلغ
- حفظ الرسالة كـ إثبات دفع مع الفاتورة

### 🔷 نظام الفواتير [zenodo](https://zenodo.org/records/15689034)
- فاتورة تُولَّد تلقائياً من رسالة SMS أو يدوياً
- تصدير PDF احترافي مع لوجو وبيانات المستخدم
- مشاركة الفاتورة عبر WhatsApp/Email
- أرشيف فواتير مرتب بالشهر والسنة
- فاتورة تجمع كل طلبات الشهر

### 🔷 لوحة التحكم والتقارير
- إجمالي المصروفات اليومية/الشهرية مع رسم بياني
- نسبة الطلبات المدفوعة vs المعلقة
- تحذير عند تجاوز الميزانية الشهرية
- تاريخ كامل للمعاملات

***

## 🗄️ هيكل قاعدة البيانات

```sql
-- الطلبات
orders (id, title, amount, currency, due_date, 
        status, category_id, sms_id, plan_type, notes)

-- الفواتير
invoices (id, order_id, pdf_path, created_at, 
          sms_proof, total_amount)

-- رسائل SMS المحفوظة
sms_records (id, sender, body, amount, 
             received_at, bank_name, is_linked)

-- التصنيفات
categories (id, name, icon, color, monthly_limit)

-- الخطط
user_plans (id, plan_type, monthly_budget, 
            currency, start_date)
```

***

## 🚀 مراحل التطوير المقترحة

1. **المرحلة 1** — الـ Core: قاعدة البيانات، نظام الخطط، إدارة الطلبات اليدوية
2. **المرحلة 2** — SMS Integration: قراءة الرسائل، فلترة البنوك، استخراج البيانات بـ Regex
3. **المرحلة 3** — الفواتير: توليد PDF، الأرشيف، المشاركة
4. **المرحلة 4** — التقارير: الإحصائيات، الرسوم البيانية، التنبيهات
5. **المرحلة 5** — الـ Polish: Onboarding، Dark Mode، تعدد اللغات (عربي/إنجليزي)

***

> ⚠️ **ملاحظة مهمة**: ميزة قراءة SMS تعمل على **Android فقط** — iOS لا يسمح بذلك بسبب قيود المنصة. للنشر على Google Play، ستحتاج تبرير واضح لصلاحية `READ_SMS` في نموذج التطبيق. [pub](https://pub.dev/packages/android_sms_reader/versions/0.0.6)

هل تريد أبدأ معك بكتابة كود مرحلة معينة، أو تريد تفصيل أكثر في جزء محدد؟