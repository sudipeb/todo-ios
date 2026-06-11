//
//  AddTodoView.swift
//  todoapp
//
//  Created by ebpearls on 11/06/2026.
//

import SwiftUI

/// A view for creating a new Todo item.
struct AddTodoView: View {
    /// Environment property to dismiss the current view.
    @Environment(\.dismiss) private var dismiss
    
    /// State management for the add todo logic.
    @State private var viewModel = AddTodoViewModel(repository: LocalTodoRepository.shared)

    var body: some View {
        Form {
            Section("Basic Information") {
                TextField("Title", text: $viewModel.title)
                
                TextField("Description", text: $viewModel.notes, axis: .vertical)
                    .lineLimit(3...5)
            }
            
            Section("Details") {
                Toggle("Has Deadline", isOn: $viewModel.hasDeadline)
                
                if viewModel.hasDeadline {
                    DatePicker("Deadline", selection: $viewModel.dueDate, displayedComponents: .date)
                }
                
                Picker("Priority", selection: $viewModel.priority) {
                    Text("Low").tag(1)
                    Text("Medium").tag(2)
                    Text("High").tag(3)
                }
                .pickerStyle(.segmented)
            }
        }
        .navigationTitle("Add Todo")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    viewModel.saveTodo()
                    dismiss()
                }
                // Disable save button if title is empty
                .disabled(viewModel.title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
            
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") {
                    dismiss()
                }
            }
        }
    }
}
