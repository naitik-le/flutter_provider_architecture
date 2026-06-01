# Flutter Provider Architecture

> **Enterprise-grade, production-ready Flutter application architecture using Provider state management.**

A comprehensive, modular, scalable, and reusable Flutter project template following Clean Architecture principles with feature-first organization.

---

## 📋 Table of Contents

- [Architecture Overview](#architecture-overview)
- [Folder Structure](#folder-structure)
- [Getting Started](#getting-started)
- [Core Modules](#core-modules)
- [Feature Module Guide](#feature-module-guide)
- [Provider Patterns](#provider-patterns)
- [Widget Library](#widget-library)
- [Theme System](#theme-system)
- [Networking](#networking)
- [Localization](#localization)
- [Naming Conventions](#naming-conventions)
- [Best Practices](#best-practices)

---

## 🏗️ Architecture Overview

```
┌─────────────────────────────────────────────┐
│                Presentation                  │
│  (Screens, Widgets, Providers)              │
├─────────────────────────────────────────────┤
│               Domain (Business Logic)        │
│  (Entities, Use Cases, Repository Contracts)│
├─────────────────────────────────────────────┤
│                    Data                      │
│  (Models, Repositories, Data Sources)       │
├─────────────────────────────────────────────┤
│                    Core                      │
│  (Network, Storage, Theme, DI, Utils)       │
└─────────────────────────────────────────────┘
```

### Key Principles
- **SOLID** — Single responsibility, dependency inversion throughout
- **DRY** — Reusable base classes, mixins, and extensions
- **Feature-first** — Each feature is self-contained with data/domain/presentation layers
- **Separation of Concerns** — UI never calls APIs directly; always goes through providers → repositories
- **Testable** — Every layer is abstraced and injectable

---

## 📁 Folder Structure

```
lib/
├── core/                          # Shared infrastructure
│   ├── config/                    # Environment & feature flags
│   │   ├── app_config.dart        # Dev/Staging/Prod configuration
│   │   └── feature_flags.dart     # Runtime feature toggles
│   ├── constants/                 # App-wide constants
│   │   ├── app_constants.dart     # Timeouts, pagination sizes
│   │   ├── api_endpoints.dart     # All API endpoint paths
│   │   ├── storage_keys.dart      # SharedPreferences/Secure keys
│   │   └── asset_paths.dart       # Image/icon/lottie paths
│   ├── dependency_injection/      # GetIt service locator
│   │   └── injection.dart         # DI registration
│   ├── errors/                    # Error handling
│   │   ├── app_exception.dart     # Exception hierarchy
│   │   ├── failure.dart           # Failure classes (Equatable)
│   │   └── error_handler.dart     # Centralized error mapper
│   ├── extensions/                # Dart/Flutter extensions
│   │   ├── context_extensions.dart
│   │   ├── string_extensions.dart
│   │   ├── date_extensions.dart
│   │   ├── num_extensions.dart
│   │   └── widget_extensions.dart
│   ├── network/                   # Dio-based networking
│   │   ├── api_client.dart        # HTTP client
│   │   ├── api_response.dart      # Generic response wrappers
│   │   └── interceptors/          # Auth, retry, connectivity
│   ├── providers/                 # Base provider patterns
│   │   ├── base_provider.dart     # State machine (loading/error/success)
│   │   ├── base_list_provider.dart# Pagination, search, filter
│   │   ├── app_providers.dart     # Central provider registration
│   │   ├── theme_provider.dart    # Light/dark/system theme
│   │   └── connectivity_provider.dart
│   ├── routes/                    # Navigation
│   │   ├── app_router.dart        # Route generation with animations
│   │   └── route_names.dart       # Route name constants
│   ├── storage/                   # Local & secure storage
│   │   ├── local_storage.dart     # SharedPreferences abstraction
│   │   ├── secure_storage.dart    # FlutterSecureStorage abstraction
│   │   └── cache_manager.dart     # TTL-based cache
│   ├── theme/                     # Design system
│   │   ├── app_theme.dart         # Light & dark ThemeData
│   │   ├── app_colors.dart        # Semantic color tokens
│   │   ├── app_text_styles.dart   # Typography scale
│   │   ├── app_spacing.dart       # Spacing tokens
│   │   ├── app_radius.dart        # Border radius tokens
│   │   ├── app_dimensions.dart    # Size constants
│   │   ├── app_shadows.dart       # Elevation shadows
│   │   └── app_animations.dart    # Duration & curve constants
│   ├── utils/                     # Utility classes
│   │   ├── app_logger.dart        # Colorized debug logger
│   │   └── debouncer.dart         # Debounce utility
│   ├── validators/                # Form validation
│   │   └── form_validators.dart   # Email, phone, PAN, Aadhaar, etc.
│   └── widgets/                   # Reusable widget library
│       ├── buttons/
│       │   └── primary_button.dart
│       ├── inputs/
│       │   ├── custom_text_field.dart
│       │   └── password_text_field.dart
│       └── display/
│           └── no_internet_widget.dart
│
├── features/                      # Feature modules
│   ├── auth/
│   │   └── presentation/
│   │       ├── providers/auth_provider.dart
│   │       └── screens/
│   │           ├── login_screen.dart
│   │           ├── register_screen.dart
│   │           ├── forgot_password_screen.dart
│   │           └── otp_verification_screen.dart
│   ├── dashboard/
│   │   └── presentation/
│   │       ├── providers/dashboard_provider.dart
│   │       └── screens/dashboard_screen.dart
│   ├── profile/
│   │   └── presentation/screens/
│   │       ├── profile_screen.dart
│   │       └── edit_profile_screen.dart
│   └── settings/
│       └── presentation/screens/settings_screen.dart
│
├── shared/                        # Shared across features
│   ├── enums/
│   │   ├── view_state.dart
│   │   ├── auth_status.dart
│   │   └── sort_order.dart
│   └── helpers/
│       └── result.dart            # Result<T> (Success/Failure)
│
├── app.dart                       # Root MaterialApp widget
├── main.dart                      # Default entry (→ dev)
├── main_dev.dart                  # Dev environment bootstrap
└── main_prod.dart                 # Prod environment bootstrap
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK ≥ 3.29.0
- Dart SDK ≥ 3.5.0

### Setup

```bash
# 1. Get dependencies
flutter pub get

# 2. Run in dev mode
flutter run

# 3. Run in production mode
flutter run -t lib/main_prod.dart

# 4. Build APK
flutter build apk --release -t lib/main_prod.dart
```

### Multi-Environment

| Command | Environment | Base URL |
|---------|-------------|----------|
| `flutter run` | Dev | `api.dev.example.com` |
| `flutter run -t lib/main_prod.dart` | Prod | `api.example.com` |

---

## 🧩 Core Modules

### Error Handling
Three-layer error architecture:
1. **Exceptions** (`AppException`) — thrown at the data layer
2. **Failures** (`Failure`) — used at the domain/presentation layer
3. **ErrorHandler** — maps exceptions → failures with user-friendly messages

### Result Type
Functional error handling without try/catch:
```dart
Result<User> result = await repository.getUser();
result.when(
  success: (user) => setState(ViewState.success),
  failure: (error) => setError(error.message),
);
```

### Dependency Injection
Using **GetIt** with modular registration:
```dart
// Register in injection.dart
getIt.registerLazySingleton<ApiClient>(() => ApiClient());

// Use anywhere
final api = getIt<ApiClient>();
```

---

## 🧱 Feature Module Guide

### Creating a New Feature

```
lib/features/your_feature/
├── data/
│   ├── models/           # JSON-serializable data models
│   ├── datasources/      # Remote & local data sources
│   └── repositories/     # Repository implementations
├── domain/
│   ├── entities/          # Pure business objects
│   ├── repositories/      # Abstract repository contracts
│   └── usecases/          # Business logic use cases
└── presentation/
    ├── providers/         # ChangeNotifier providers
    ├── screens/           # Full-screen widgets
    └── widgets/           # Feature-specific widgets
```

### Steps:
1. Create the folder structure above
2. Define your **entity** (domain layer)
3. Create the **repository contract** (domain layer)
4. Implement the **model** with `fromJson`/`toJson` (data layer)
5. Implement the **repository** (data layer)
6. Create the **provider** extending `BaseProvider` or `BaseListProvider`
7. Register in **DI** (`injection.dart`) and **AppProviders**
8. Build the **screen** using `Consumer<YourProvider>`

---

## 📦 Provider Patterns

### BaseProvider
Every provider gets free state management:

```dart
class UserProvider extends BaseProvider {
  Future<void> fetchUser() async {
    await runAsync(() async {
      _user = await _repository.getUser();
      return _user;
    });
  }
}
```

States: `idle` → `loading` → `success` | `error` | `empty`

### BaseListProvider
For paginated lists with search/filter:

```dart
class OrderListProvider extends BaseListProvider<Order> {
  @override
  Future<List<Order>> fetchItems(int page, int pageSize) async {
    return await _repository.getOrders(page: page, pageSize: pageSize);
  }
}
```

Auto-provides: `loadItems()`, `loadMore()`, `refresh()`, `search()`, `applyFilters()`

### Using in UI
```dart
Consumer<UserProvider>(
  builder: (context, provider, _) {
    if (provider.isLoading) return CircularProgressIndicator();
    if (provider.isError) return Text(provider.errorMessage!);
    return UserWidget(user: provider.user);
  },
)
```

---

## 🎨 Theme System

### Design Tokens
| Token | File | Example |
|-------|------|---------|
| Colors | `app_colors.dart` | `AppColors.primary`, `AppColors.error` |
| Typography | `app_text_styles.dart` | `AppTextStyles.headlineLarge` |
| Spacing | `app_spacing.dart` | `AppSpacing.md` (16px) |
| Radius | `app_radius.dart` | `AppRadius.borderRadiusMd` |
| Shadows | `app_shadows.dart` | `AppShadows.md` |
| Dimensions | `app_dimensions.dart` | `AppDimensions.buttonHeightMd` |
| Animations | `app_animations.dart` | `AppAnimations.normal` (300ms) |

### Theme Switching
```dart
// Toggle theme
context.read<ThemeProvider>().toggleTheme();

// Check current theme
context.isDarkMode; // via extension
```

---

## 🌐 Networking

### Dio Client with Interceptor Chain
```
Request → ConnectivityInterceptor → AuthInterceptor → RetryInterceptor → Logger → Server
```

### Making Requests
```dart
// Simple GET
final response = await apiClient.get('/users');

// Typed GET with parsing
final user = await apiClient.getAndParse<User>(
  '/users/1',
  fromJson: User.fromJson,
);

// File upload
await apiClient.upload('/upload', formData: formData);
```

---

## 🌍 Localization

Supports: **English** 🇺🇸 | **Hindi** 🇮🇳 | **Gujarati** 🇮🇳

Translation files: `assets/translations/{en,hi,gu}.json`

### Adding a New Language
1. Create `assets/translations/{code}.json`
2. Add supported locale in `app.dart`

---

## 📐 Naming Conventions

| Item | Convention | Example |
|------|-----------|---------|
| Files | `snake_case` | `auth_provider.dart` |
| Classes | `PascalCase` | `AuthProvider` |
| Variables | `camelCase` | `isLoading` |
| Constants | `camelCase` | `defaultPageSize` |
| Private | `_prefixed` | `_apiClient` |
| Enums | `PascalCase.camelCase` | `ViewState.loading` |
| Routes | `/kebab-case` | `/forgot-password` |
| Assets | `snake_case` | `app_icon.png` |

---

## ✅ Best Practices

1. **Never call APIs from UI** — Always go through providers → repositories
2. **Extend BaseProvider** — Don't repeat loading/error logic
3. **Use context extensions** — `context.showSnackBar()` instead of `ScaffoldMessenger.of(context)`
4. **Use design tokens** — `AppSpacing.md` instead of `16.0`
5. **Use Result type** — For operations that can fail
6. **Register in DI** — Every service/repository goes through GetIt
7. **One provider per feature** — Keep providers focused
8. **Validate in validators** — Use `FormValidators.compose([...])` for forms
9. **Log with AppLogger** — Never use `print()` directly
10. **Secure sensitive data** — Use `SecureStorageService` for tokens

---

## 📜 License

This project architecture template is free to use for any commercial or personal Flutter project.

---

Built with ❤️ using Flutter + Provider + Clean Architecture
