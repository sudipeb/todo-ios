//
//  LocalStorage.swift
//  todoapp
//
//  Created by ebpearls on 11/06/2026.
//

import Foundation

/// A utility class for persisting data to `UserDefaults`.
/// Handles JSON encoding and decoding for the `Todo` model.
final class LocalStorage {
    /// Key used for storage in UserDefaults.
    private let key = "todos"
    
    /// Saves an array of todos to UserDefaults.
    /// - Parameter todos: The array of `Todo` objects to persist.
    func saveTodos(_ todos: [Todo]) {
        do {
            let data = try JSONEncoder().encode(todos)
            UserDefaults.standard.set(data, forKey: key)
        } catch {
            print("Failed to save todos: \(error.localizedDescription)")
        }
    }
    
    /// Loads todos from UserDefaults.
    /// - Returns: An array of `Todo` objects, or an empty array if none exist or loading fails.
    func loadTodos() -> [Todo] {
        guard let data = UserDefaults.standard.data(forKey: key) else {
            return []
        }
        
        do {
            return try JSONDecoder().decode([Todo].self, from: data)
        } catch {
            print("Failed to load todos: \(error.localizedDescription)")
            return []
        }
    }
}
