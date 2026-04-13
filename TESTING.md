# Testing Guide

## Overview

This document outlines the testing strategy for Helper Today app.

## Test Structure

```
test/
├── unit/
│   ├── services/
│   │   ├── budget_monitor_service_test.dart
│   │   └── sms_auto_link_service_test.dart
│   └── all_unit_tests.dart
├── widget/
│   └── pages/
│       ├── app_lock_settings_page_test.dart
│       ├── salary_report_page_test.dart
│       └── savings_goals_page_test.dart
└── integration/
```

## Running Tests

### Run all tests
```bash
flutter test
```

### Run unit tests only
```bash
flutter test test/unit/
```

### Run widget tests only
```bash
flutter test test/widget/
```

### Run with coverage
```bash
flutter test --coverage
```

## Test Types

### 1. Unit Tests

Unit tests verify the logic of individual functions and classes without dependencies.

**BudgetMonitorService Tests:**
- Alert type calculation (safe, caution, warning, exceeded)
- Alert color calculation
- Budget percentage calculations
- Edge cases (zero budget, exceeded budget)

**SmsAutoLinkService Tests:**
- Amount difference calculation
- Days difference calculation
- Confidence level determination
- Match confidence calculation
- Tolerance boundaries

### 2. Widget Tests

Widget tests verify that UI components render correctly and respond to interactions.

**SalaryReportPage Tests:**
- Page title display
- Loading state
- Salary card display
- Breakdown rows
- Edit button presence

**AppLockSettingsPage Tests:**
- Page title display
- Loading state
- Lock/unlock status display
- Biometric availability message
- Toggle switch functionality
- Security tips card

**SavingsGoalsPage Tests:**
- Page title display
- Loading state
- Overview card display
- Empty state handling
- Add button presence

### 3. Integration Tests

Integration tests verify that multiple components work together correctly.

> Note: Integration tests require full app setup and are planned for future implementation.

## Test Naming Convention

Tests should follow the pattern:
```
test_<subject>_<scenario>_<expected_result>
```

Example:
```dart
testWidgets('should display salary card with net income', ...)
test('should return exceeded when percentage >= 100', ...)
```

## Mocking

For widget tests, mock cubits are created to provide controlled state:

```dart
class _MockSalaryReportCubit extends Cubit<SalaryReportState> {
  _MockSalaryReportCubit({
    bool isLoading = false,
    double salary = 0,
    // ... other parameters
  }) : super(SalaryReportState(
    isLoading: isLoading,
    salary: salary,
    // ... other state values
  ));
}
```

## Best Practices

1. **Test one thing at a time** - Each test should verify a single behavior
2. **Use descriptive names** - Test names should clearly describe what is being tested
3. **Arrange-Act-Assert** - Structure tests with clear setup, execution, and verification phases
4. **Test edge cases** - Include tests for boundary conditions and error scenarios
5. **Keep tests independent** - Tests should not depend on each other

## Coverage Goals

- **Services**: 80%+ coverage
- **BLoC/Cubit**: 90%+ coverage
- **UI Widgets**: Key user flows covered

## CI/CD

Tests run automatically on:
- Pull request creation
- Pull request updates
- Main branch commits

## Adding New Tests

1. Create test file in appropriate directory
2. Follow naming conventions
3. Add tests to `all_unit_tests.dart` or create new test file
4. Run tests locally before committing
5. Verify tests pass in CI

---

*Last Updated: April 2026*
