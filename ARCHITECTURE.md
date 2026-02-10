# Architecture Overview

This project follows a **Feature-First Clean Architecture** approach to ensure scalability, testability, and separation of concerns.

## Directory Structure

```
lib/
├── core/               # Core components shared across the app
│   ├── theme/          # App theme, colors, typography
│   ├── widgets/        # Reusable UI widgets
│   ├── utils/          # Helper functions and extensions
│   ├── di/             # Dependency Injection setup (GetIt)
│   └── navigation/     # Navigation routes (GoRouter)
├── features/           # Feature modules
│   ├── library/        # Library feature (List of decks)
│   ├── deck_creation/  # Create Deck feature
│   ├── study/          # Study session feature
│   └── stats/          # Statistics feature
│       ├── data/       # Data layer (Models, Repositories Implementation)
│       ├── domain/     # Domain layer (Entities, UseCases, Repository Interfaces)
│       └── presentation/ # Presentation layer (Stores, Pages, Widgets)
└── main.dart           # App entry point
```

## Layers

### 1. Presentation Layer
- **Pages**: Screen UI built with Flutter Widgets.
- **Widgets**: Reusable components specific to a feature.
- **Stores (MobX)**: Manages state using MobX. Contains observables, actions, and computed values. No `setState` is used.

### 2. Domain Layer
- **Entities**: Pure Dart objects representing the core business logic.
- **Use Cases**: Encapsulate specific business rules.
- **Repository Interfaces**: Abstract definitions for data access.

### 3. Data Layer
- **Models**: Data transfer objects (DTOs) that extend entities, often with JSON serialization.
- **Repositories**: Implement the repository interfaces defined in the domain layer.
- **Data Sources**: Handle raw data access (API, Database, Local Storage).

## State Management (MobX)

- Using `mobx` and `flutter_mobx` for reactive state management.
- Stores are injected using `get_it`.
- UI observes stores using `Observer` widgets.

## Navigation (GoRouter)

- Declarative routing using `go_router`.
- Supports deep linking and nested navigation (ShellRoute).

## Dependency Injection (GetIt)

- A service locator pattern is used to register and retrieve dependencies (Repositories, UseCases, Stores).
