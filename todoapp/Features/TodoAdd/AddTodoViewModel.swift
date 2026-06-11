//
//  AddTodoViewModel.swift
//  todoapp
//
//  Created by ebpearls on 11/06/2026.
//

import Foundation
import Observation

/// ViewModel for the Add Todo screen.
/// Manages the state of the input fields and the saving logic.
@Observable
final class AddTodoViewModel {
    /// Input for the todo title.
    var title = ""
    
    /// Input for the todo description/notes.
    var notes = ""
    
    /// Input for the todo deadline.
    var dueDate = Date()
    
    /// Input for the todo priority level.
    var priority = 1
    
    /// Toggle state for whether the todo has a deadline.
    var hasDeadline = false

    /// The repository used for data operations.
    private let repository: TodoRepository

    /// Initializes the ViewModel with a repository.
    /// - Parameter repository: The data repository.
    init(repository: TodoRepository) {
        self.repository = repository
    }

    /// Validates and saves the new todo to the repository.
    func saveTodo() {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        
        // Ensure title is not empty before saving
        guard !trimmedTitle.isEmpty else { return }

        let todo = Todo(
            title: trimmedTitle,
            dueDate: hasDeadline ? dueDate : nil,
            notes: notes.isEmpty ? nil : notes,
            priority: priority
        )

        repository.addTodo(todo: todo)
        
        // Reset fields for next use
        resetFields()
    }
    
    /// Resets all input fields to their default states.
    private func resetFields() {
        title = ""
        notes = ""
        dueDate = Date()
        priority = 1
        hasDeadline = false
    }
}
