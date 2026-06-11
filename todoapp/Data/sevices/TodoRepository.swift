//
//  TodoRepository.swift
//  todoapp
//
//  Created by ebpearls on 11/06/2026.
//

import Foundation

/// A protocol defining the requirements for a Todo data repository.
/// This abstraction allows for easy swapping of data sources (e.g., Local vs. Remote).
protocol TodoRepository {
    /// Fetches all available todos.
    /// - Returns: An array of `Todo` objects.
    func getTodos() -> [Todo]
    
    /// Adds a new todo to the repository.
    /// - Parameter todo: The `Todo` object to add.
    func addTodo(todo: Todo)
    
    /// Updates an existing todo in the repository.
    /// - Parameter todo: The `Todo` object with updated information.
    func update(todo: Todo)
    
    /// Deletes a todo from the repository by its identifier.
    /// - Parameter id: The `UUID` of the todo to delete.
    func delete(id: UUID)
}
