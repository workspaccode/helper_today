# Contributing to Helper Today

Thank you for considering contributing to Helper Today! This guide will help you get started.

## 📋 Code of Conduct

By participating in this project, you agree to abide by our [Code of Conduct](CODE_OF_CONDUCT.md). Please be respectful and constructive.

## 🚀 How to Contribute

### 1. Reporting Bugs

If you find a bug, please create an issue with:
- A clear, descriptive title
- Steps to reproduce the bug
- Expected vs actual behavior
- Screenshots if applicable

### 2. Suggesting Features

We welcome feature suggestions! Please:
- Search existing issues first
- Clearly describe the feature
- Explain the use case
- Provide mockups if possible

### 3. Pull Requests

#### Before submitting:
1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Make your changes
4. Add tests if applicable
5. Run `flutter analyze` to check for issues
6. Commit with clear messages

#### PR Guidelines:
- Follow the existing code style
- Keep PRs focused and small
- Update documentation if needed
- Ensure all tests pass

## 🛠️ Development Setup

```bash
# Clone the repository
git clone https://github.com/your-repo/helper_today.git
cd helper_today

# Install dependencies
flutter pub get

# Generate code
flutter pub run build_runner build --delete-conflicting-outputs

# Run the app
flutter run

# Run tests
flutter test

# Analyze code
flutter analyze
```

## 📁 Project Structure

```
lib/
├── app/           # App config, DI, routing
├── core/          # Constants, design system, utils
├── database/      # DAOs and tables
├── features/      # Feature modules (orders, sms, etc.)
└── main.dart      # Entry point
```

## 🎯 Priority Areas

- [ ] Notification scheduling
- [ ] SMS auto-linking algorithm
- [ ] Invoice PDF generation
- [ ] Budget alerts
- [ ] Security features

## 📝 Coding Standards

- Use **flutter_bloc** for state management
- Follow **Clean Architecture** (domain/data/presentation)
- Use **freezed** for immutable models
- Add **documentation** for complex functions
- Write **meaningful commit messages**

## ❓ Questions?

- Open an issue for bugs/features
- Join our discussions
- Check existing issues before creating new ones

---

**Thank you for your contribution! 🎉**