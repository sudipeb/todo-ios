//
//  LocalTodoRepository.swift
//  todoapp
//
//  Created by ebpearls on 11/06/2026.
//

import Foundation

/// A concrete implementation of `TodoRepository` that manages todos locally using `LocalStorage`.
/// Implemented as a singleton to ensure data consistency across the application.
final class LocalTodoRepository: TodoRepository {
    /// Shared singleton instance.
    static let shared = LocalTodoRepository()
    
    /// Persistence layer for saving and loading todos.
    private let storage = LocalStorage()
    
    /// In-memory cache of todos.
    private var todos: [Todo] = []
    
    /// Private initializer to enforce singleton pattern.
    /// Loads initial data from persistent storage.
    init() {
        self.todos = storage.loadTodos()
    }
    
    /// Fetches todos from the in-memory cache.
    func getTodos() -> [Todo] {
        return todos
    }
    
    /// Adds a new todo and persists the updated list.
    func addTodo(todo: Todo) {
        todos.append(todo)
        save()
    }
    
    /// Updates an existing todo if found and persists changes.
    func update(todo: Todo) {
        if let index = todos.firstIndex(where: { $0.id == todo.id }) {
            todos[index] = todo
            save()
        }
    }
    
    /// Removes a todo by ID and persists the updated list.
    func delete(id: UUID) {
        todos.removeAll { $0.id == id }
        save()
    }
    
    /// Internal helper to sync in-memory data with persistent storage.
    private func save() {
        storage.saveTodos(todos)
    }
}
