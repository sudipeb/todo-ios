//
//  TodoRowView.swift
//  todoapp
//
//  Created by ebpearls on 11/06/2026.
//

import SwiftUI

/// A reusable view representing a single row in the Todo list.
struct TodoRowView: View {
    /// The todo data for this row.
    let todo: Todo
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                // Title with completion styling
                Text(todo.title)
                    .font(.headline)
                    .strikethrough(todo.isCompleted)
                    .foregroundColor(todo.isCompleted ? .secondary : .primary)
                
                // Optional description snippet
                if let notes = todo.notes {
                    Text(notes)
                        .font(.caption)
                        .lineLimit(1)
                        .foregroundColor(.secondary)
                }
                
                HStack {
                    // Optional deadline with overdue indicator
                    if let dueDate = todo.dueDate {
                        Label(dueDate.formatted(date: .abbreviated, time: .omitted), systemImage: "calendar")
                            .font(.caption2)
                            .foregroundColor(isOverdue ? .red : .secondary)
                    }
                    
                    // Optional priority badge
                    if let priority = todo.priority {
                        Text(priorityLabel(for: priority))
                            .font(.caption2)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(priorityColor(for: priority).opacity(0.2))
                            .foregroundColor(priorityColor(for: priority))
                            .clipShape(Capsule())
                    }
                }
            }
            
            Spacer()
            
            // Completion status icon
            Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                .foregroundColor(todo.isCompleted ? .green : .secondary)
        }
        .padding(.vertical, 4)
    }
    
    /// Checks if the todo is overdue (deadline has passed and not completed).
    private var isOverdue: Bool {
        guard let dueDate = todo.dueDate, !todo.isCompleted else { return false }
        return dueDate < Calendar.current.startOfDay(for: Date())
    }
    
    /// Maps numeric priority to a human-readable label.
    private func priorityLabel(for priority: Int) -> String {
        switch priority {
        case 1: return "Low"
        case 2: return "Medium"
        case 3: return "High"
        default: return "Unknown"
        }
    }
    
    /// Maps numeric priority to a representative color.
    private func priorityColor(for priority: Int) -> Color {
        switch priority {
        case 1: return .blue
        case 2: return .orange
        case 3: return .red
        default: return .gray
        }
    }
}
