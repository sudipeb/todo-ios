//
//  TodoDetailViewModel.swift
//  todoapp
//
//  Created by ebpearls on 11/06/2026.
//

import Foundation
import Observation

/// ViewModel for the Todo Detail screen.
/// Manages the editing and updating of an existing todo.
@Observable
final class TodoDetailViewModel {
    /// The todo item being edited.
    var todo: Todo

    /// The repository used for data operations.
    private let repository: TodoRepository

    /// Initializes the ViewModel with a todo and a repository.
    /// - Parameters:
    ///   - todo: The `Todo` object to edit.
    ///   - repository: The data repository.
    init(
        todo: Todo,
        repository: TodoRepository
    ) {
        self.todo = todo
        self.repository = repository
    }

    /// Saves the current changes to the repository.
    func saveChanges() {
        repository.update(todo: todo)
    }

    /// Toggles the completion status of the current todo.
    func toggleCompleted() {
        todo.isCompleted.toggle()
    }
}
