//
//  Todo.swift
//  todoapp
//
//  Created by ebpearls on 11/06/2026.
//

import Foundation

/// A model representing a single Todo item.
/// Conforms to `Identifiable` for use in SwiftUI Lists and `Codable` for persistence.
struct Todo: Identifiable, Codable {
    /// Unique identifier for the todo item.
    let id: UUID
    
    /// The main title or task description.
    var title: String
    
    /// Indicates whether the task has been completed.
    var isCompleted: Bool
    
    /// The date and time when the todo was created.
    var createdAt: Date
    
    /// Optional deadline for the task.
    var dueDate: Date?
    
    /// Optional detailed notes or description.
    var notes: String?
    
    /// Optional priority level (e.g., 1 for Low, 2 for Medium, 3 for High).
    var priority: Int?
    
    /// Initializes a new Todo item.
    /// - Parameters:
    ///   - id: Unique identifier (defaults to a new UUID).
    ///   - title: The title of the todo.
    ///   - isCompleted: Initial completion status (defaults to false).
    ///   - createdAt: Creation date (defaults to current date).
    ///   - dueDate: Optional deadline.
    ///   - notes: Optional additional notes.
    ///   - priority: Optional priority level.
    init(
        id: UUID = UUID(),
        title: String,
        isCompleted: Bool = false,
        createdAt: Date = Date(),
        dueDate: Date? = nil,
        notes: String? = nil,
        priority: Int? = nil
    ) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
        self.createdAt = createdAt
        self.dueDate = dueDate
        self.notes = notes
        self.priority = priority
    }
}
