//
//  TodoDetailView.swift
//  todoapp
//
//  Created by ebpearls on 11/06/2026.
//

import SwiftUI

/// A view for viewing and editing the details of an existing Todo item.
struct TodoDetailView: View {
    /// Environment property to dismiss the current view.
    @Environment(\.dismiss) private var dismiss
    
    /// State management for the detail and editing logic.
    @State private var viewModel: TodoDetailViewModel

    /// Initializes the view with a specific todo.
    /// - Parameter todo: The todo item to display.
    init(todo: Todo) {
        _viewModel = State(
            initialValue: TodoDetailViewModel(
                todo: todo,
                repository: LocalTodoRepository.shared
            )
        )
    }

    var body: some View {
        Form {
            Section("Basic Information") {
                TextField("Title", text: $viewModel.todo.title)
                
                // Custom binding to handle optional notes
                TextField("Description", text: Binding(
                    get: { viewModel.todo.notes ?? "" },
                    set: { viewModel.todo.notes = $0.isEmpty ? nil : $0 }
                ), axis: .vertical)
                .lineLimit(3...5)
            }
            
            Section("Status & Details") {
                Toggle("Completed", isOn: $viewModel.todo.isCompleted)
                
                // Custom binding to handle optional dueDate
                DatePicker("Deadline", selection: Binding(
                    get: { viewModel.todo.dueDate ?? Date() },
                    set: { viewModel.todo.dueDate = $0 }
                ), displayedComponents: .date)
                
                // Custom binding to handle optional priority
                Picker("Priority", selection: Binding(
                    get: { viewModel.todo.priority ?? 1 },
                    set: { viewModel.todo.priority = $0 }
                )) {
                    Text("Low").tag(1)
                    Text("Medium").tag(2)
                    Text("High").tag(3)
                }
                .pickerStyle(.segmented)
            }
        }
        .navigationTitle("Todo Detail")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    viewModel.saveChanges()
                    dismiss()
                }
            }
        }
    }
}
