# TodoApp - Project Documentation

## Overview
TodoApp is a modern iOS application built with SwiftUI and the Observation framework. It follows a clean architecture pattern (MVVM + Repository) to ensure scalability, maintainability, and ease of testing.

---

## Folder Structure

The project is organized into logical layers to separate concerns:

```text
todoapp/
├── Data/                       # Data Layer
│   ├── Models/                 # Domain Models
│   │   └── Todo.swift          # The central Todo data structure
│   └── services/               # Data Services & Repositories
│       ├── TodoRepository.swift # Protocol defining data operations
│       └── LocalTodoRepository.swift # Implementation using LocalStorage
├── Features/                   # Presentation Layer (UI & Logic)
│   ├── TodoAdd/                # Add Todo Screen
│   │   ├── AddTodoView.swift
│   │   └── AddTodoViewModel.swift
│   ├── TodoDetail/             # View/Edit Todo Screen
│   │   ├── TodoDetailView.swift
│   │   └── TodoDetailViewModel.swift
│   └── TodoList/               # Main List Screen
│       ├── TodoListView.swift
│       ├── TodoListViewModel.swift
│       └── TodoRowView.swift   # Reusable row component
├── common/                     # Shared Utilities
│   ├── Extensions.swift        # Swift/Foundation extensions
│   └── LocalStorage.swift      # UserDefaults persistence wrapper
└── todoappApp.swift            # Main Application Entry Point
```

---

## Architecture & Data Flow

### 1. Model (Data/Models)
The `Todo` struct is the source of truth. It is `Codable` for persistence and `Identifiable` for UI binding.

### 2. Repository Pattern (Data/services)
We use a `TodoRepository` protocol to abstract data operations.
- **`LocalTodoRepository`**: A singleton (`.shared`) that manages an in-memory cache and syncs with `UserDefaults` via `LocalStorage`.
- **Why Singleton?**: Ensures that every screen in the app views and modifies the same set of data without needing complex dependency injection.

### 3. MVVM (Features/)
Each feature consists of a **View** and a **ViewModel**.
- **View**: Handles layout and user interaction. It uses `@State` to hold its ViewModel instance.
- **ViewModel**: Uses the `@Observable` macro. It contains the business logic and interacts with the `LocalTodoRepository.shared`.

---

## Navigation Flow

The app uses a hierarchical navigation pattern managed by `NavigationStack`.

### 1. Main List (`TodoListView`)
- **Initial State**: Calls `viewModel.loadTodos()` in `.onAppear` to fetch the latest data from the shared repository.
- **Folder Location**: `Features/TodoList/`
- **Navigation Options**:
    - **Tap "+" Button**: Navigates to `AddTodoView`.
    - **Tap Todo Row**: Navigates to `TodoDetailView` passing the selected `Todo` object.

### 2. Add Todo (`AddTodoView`)
- **Purpose**: Creates a new `Todo` entry.
- **Folder Location**: `Features/TodoAdd/`
- **Flow**:
    1. User fills in title, description, deadline, and priority.
    2. User taps **Save**.
    3. `AddTodoViewModel` creates the `Todo` object and calls `repository.addTodo()`.
    4. The view is dismissed via `@Environment(\.dismiss)`.
    5. User returns to `TodoListView`, which automatically refreshes its content.

### 3. Todo Detail (`TodoDetailView`)
- **Purpose**: View and Edit details of an existing todo.
- **Folder Location**: `Features/TodoDetail/`
- **Flow**:
    1. User modifies any field (e.g., toggles "Completed" or changes priority).
    2. User taps **Save**.
    3. `TodoDetailViewModel` calls `repository.update()` to persist changes.
    4. The view is dismissed, returning the user to the list.

---

## Persistence
Data is persisted locally on the device using `UserDefaults`. This is handled by the `LocalStorage` utility class, ensuring that todos remain available even after the app is fully closed and restarted.
