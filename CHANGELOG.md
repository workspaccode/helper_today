# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-04-13

### Added
- **Onboarding Flow**: Complete 6-step onboarding with proper route guards
  - Onboarding pages (Welcome, Features, How it works)
  - Plan selection (Normal/Expat)
  - SMS permissions page
  - Notifications permissions page (NEW)
- **Notification Service**: Full integration with awesome_notifications
  - 5 notification channels (overdue_orders, budget_alerts, sms_detected, recurring_reminders, weekly_summary)
  - Scheduled notifications (daily, weekly)
  - Instant notifications for SMS and budget alerts
- **Settings Repository**: Added onboarding flow keys (SSOT)
  - onboarding_done, plan_selected, plan_type, monthly_budget
  - sms_permission_asked, notifications_asked, app_lock_enabled
- **Route Guards**: Complete flow guard logic
- **Database**: Full SQLite with Drift
  - Orders, SMS, Invoices, Categories, Plans, Reports tables
- **SMS Parser**: Support for 5 Saudi banks
  - AlRajhi, AlAhli, SAB, SNB, BSF
- **SMS Auto-linking Service**: Smart algorithm for matching SMS to orders
  - Amount-based matching (±1% tolerance)
  - Date-based matching (±3 days)
  - Confidence score calculation (high/medium/low)
  - Batch auto-linking with high confidence only
  - AutoLinkingHubPage for reviewing matches
- **AutoLinkingBloc**: State management for auto-linking
  - AutoLinkFindMatches, AutoLinkExecuteAll, AutoLinkExecuteMatch events
  - AutoLinkResult with processing stats

### Features
- Dashboard with monthly summary
- Orders management (CRUD, recurring, status tracking)
- SMS tracking with auto-linking to orders
- Invoice generation (PDF)
- Reports with charts and budget alerts
- Security lock with biometric/PIN support

### Technical Stack
- Flutter 3.3.0
- flutter_bloc for state management
- go_router for navigation
- drift for database
- awesome_notifications for local notifications
- get_it + injectable for DI
- pdf + printing for invoice generation