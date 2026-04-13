import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class NotificationService {
  static const String channelOverdueOrders = 'overdue_orders';
  static const String channelBudgetAlerts = 'budget_alerts';
  static const String channelSmsDetected = 'sms_detected';
  static const String channelRecurringReminders = 'recurring_reminders';
  static const String channelWeeklySummary = 'weekly_summary';

  static const int overdueNotifId = 1001;
  static const int budgetNotifId = 1002;
  static const int weeklySummaryId = 1003;

  Future<void> initialize() async {
    await AwesomeNotifications().initialize(
      'resource://drawable/app_icon',
      [
        NotificationChannel(
          channelKey: channelOverdueOrders,
          channelName: 'طلبات متأخرة',
          channelDescription: 'تذكير بالطلبات التي تجاوزت تاريخ الاستحقاق',
          defaultColor: const Color(0xFFEF5350),
          ledColor: const Color(0xFFEF5350),
          importance: NotificationImportance.High,
          defaultRingtoneType: DefaultRingtoneType.Alarm,
        ),
        NotificationChannel(
          channelKey: channelBudgetAlerts,
          channelName: 'تنبيهات الميزانية',
          channelDescription: 'تحذيرات عند اقتراب تجاوز الميزانية',
          defaultColor: const Color(0xFFFFA726),
          importance: NotificationImportance.High,
        ),
        NotificationChannel(
          channelKey: channelSmsDetected,
          channelName: 'رسائل بنكية',
          channelDescription: 'إشعار عند اكتشاف رسالة بنكية جديدة',
          defaultColor: const Color(0xFF00897B),
          importance: NotificationImportance.Default,
          playSound: true,
        ),
        NotificationChannel(
          channelKey: channelRecurringReminders,
          channelName: 'تذكير طلبات متكررة',
          channelDescription: 'تذكير قبل 2 يوم من الطلبات المتكررة',
          defaultColor: const Color(0xFF00897B),
          importance: NotificationImportance.Default,
        ),
        NotificationChannel(
          channelKey: channelWeeklySummary,
          channelName: 'ملخص أسبوعي',
          channelDescription: 'ملخص إنفاقك كل أحد الساعة 9 صباحاً',
          defaultColor: const Color(0xFF00897B),
          importance: NotificationImportance.Low,
        ),
      ],
    );
  }

  Future<bool> requestPermission() async {
    return await AwesomeNotifications().requestPermissionToSendNotifications();
  }

  Future<void> showOverdueOrderNotification({
    required int orderId,
    required String title,
    required String body,
    required int overdueDays,
    String? payload,
  }) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: orderId,
        channelKey: channelOverdueOrders,
        title: '⏰ طلب متأخر: $title',
        body: 'استحق منذ $overdueDays أيام — $body',
        notificationLayout: NotificationLayout.BigText,
        payload: payload != null ? {'orderId': payload} : null,
      ),
      actionButtons: [
        NotificationActionButton(
          key: 'PAY_NOW',
          label: 'دفع الآن ✅',
        ),
        NotificationActionButton(
          key: 'VIEW_ORDER',
          label: 'عرض',
          actionType: ActionType.Default,
        ),
      ],
    );
  }

  Future<void> showBudgetAlertNotification({
    required double percentage,
    required double spent,
    required double budget,
  }) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: budgetNotifId,
        channelKey: channelBudgetAlerts,
        title: '⚠️ اقتربت من حد الميزانية',
        body:
            'أنفقت ${percentage.toInt()}% من ميزانيتك ($spent / $budget ريال)',
        notificationLayout: NotificationLayout.ProgressBar,
        progress: percentage.toDouble(),
        payload: const {'route': '/reports'},
      ),
      actionButtons: [
        NotificationActionButton(
          key: 'VIEW_REPORTS',
          label: '📊 عرض التقارير',
          actionType: ActionType.Default,
        ),
      ],
    );
  }

  Future<void> showSmsDetectedNotification({
    required int smsId,
    required String bankName,
    required String amount,
    required String body,
    String? payload,
  }) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: smsId,
        channelKey: channelSmsDetected,
        title: '💳 $bankName — $amount ريال',
        body: body.length > 80 ? body.substring(0, 80) : body,
        notificationLayout: NotificationLayout.Messaging,
        payload: payload != null ? {'smsId': payload} : null,
      ),
      actionButtons: [
        NotificationActionButton(
          key: 'LINK_SMS',
          label: '🔗 ربط بطلب',
        ),
        NotificationActionButton(
          key: 'DISMISS',
          label: 'تجاهل',
          actionType: ActionType.DismissAction,
        ),
      ],
    );
  }

  Future<void> showRecurringReminderNotification({
    required int orderId,
    required String title,
    required DateTime dueDate,
    String? payload,
  }) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: orderId,
        channelKey: channelRecurringReminders,
        title: '🔄 تذكير: طلب متكرر',
        body: '$title يستحق في ${dueDate.day}/${dueDate.month}',
        notificationLayout: NotificationLayout.Default,
        payload: payload != null ? {'orderId': payload} : null,
      ),
      actionButtons: [
        NotificationActionButton(
          key: 'CONFIRM',
          label: '✅ تأكيد',
        ),
        NotificationActionButton(
          key: 'EDIT',
          label: '✏️ تعديل',
          actionType: ActionType.Default,
        ),
      ],
    );
  }

  Future<void> scheduleWeeklySummary({
    required int weeklyTotal,
    required int ordersCount,
  }) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: weeklySummaryId,
        channelKey: channelWeeklySummary,
        title: '📊 ملخص أسبوعك المالي',
        body: 'أنفقت $weeklyTotal ريال في $ordersCount طلبات هذا الأسبوع',
        notificationLayout: NotificationLayout.BigText,
      ),
      schedule: NotificationCalendar(
        weekday: DateTime.sunday,
        hour: 9,
        minute: 0,
        second: 0,
        repeats: true,
      ),
    );
  }

  Future<void> scheduleDailyOverdueReminder({
    required int hour,
    required int minute,
  }) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: overdueNotifId,
        channelKey: channelOverdueOrders,
        title: '⏰ لديك طلبات متأخرة',
        body: 'تحقق من طلباتك المستحقة',
        notificationLayout: NotificationLayout.Default,
      ),
      schedule: NotificationCalendar(
        hour: hour,
        minute: minute,
        second: 0,
        repeats: true,
      ),
    );
  }

  Future<void> cancelNotification(int id) async {
    await AwesomeNotifications().cancel(id);
  }

  Future<void> cancelAllNotifications() async {
    await AwesomeNotifications().cancelAll();
  }
}
