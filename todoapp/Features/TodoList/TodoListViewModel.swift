//
//  TodoListViewModel.swift
//  todoapp
//
//  Created by ebpearls on 11/06/2026.
//

import Foundation
import Observation

/// ViewModel for the main Todo List screen.
/// Manages fetching and displaying all todos.
@Observable
final class TodoListViewModel {
    /// The repository used for data operations.
    private let repository: TodoRepository
    
    /// The list of todos to be displayed in the view.
    var todos: [Todo] = []
    
    /// Initializes the ViewModel with a repository.
    /// - Parameter repository: The data repository (defaults to the shared local instance).
    init(repository: TodoRepository = LocalTodoRepository.shared) {
        self.repository = repository
    }
    
    /// Loads or refreshes the list of todos from the repository.
    func loadTodos() {
        todos = repository.getTodos()
    }
    
    /// Adds a simple todo with just a title and refreshes the list.
    /// - Parameter title: The title of the new todo.
    func addTodo(title: String) {
        let todo = Todo(title: title)
        repository.addTodo(todo: todo)
        loadTodos()
    }
}
