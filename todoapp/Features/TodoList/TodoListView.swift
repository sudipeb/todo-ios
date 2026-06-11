//
//  TodoListView.swift
//  todoapp
//
//  Created by ebpearls on 11/06/2026.
//

import SwiftUI

/// The main entry point view that displays a list of all todos.
struct TodoListView: View {
    /// State management for the list logic.
    @State private var viewModel = TodoListViewModel(
        repository: LocalTodoRepository.shared
    )
    
    var body: some View {
        NavigationStack {
            List(viewModel.todos) { todo in
                // Navigate to detail view when a row is tapped
                NavigationLink(destination: TodoDetailView(todo: todo)) {
                    TodoRowView(todo: todo)
                }
            }
            .navigationTitle("Todos")
            .onAppear {
                // Refresh list whenever the view appears
                viewModel.loadTodos()
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    // Navigate to add todo view
                    NavigationLink(destination: AddTodoView()) {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
}
