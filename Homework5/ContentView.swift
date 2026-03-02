//
//  ContentView.swift
//  Homework5
//
//  Created by m1 on 16/12/2025.
//

import SwiftUI

struct ContentView: View {

    private let manager =
        TaskManager(repository: InMemoryTaskRepository())
        // TaskManager(repository: FileTaskRepository())
        // TaskManager(repository: MockTaskRepository())

    @State private var counter = 1
    @State private var tasks: [Task] = []

    var body: some View {
        VStack(spacing: 20) {

            Button("Add Task") {
                manager.addTask(title: "Task \(counter)")
                counter += 1
                tasks = manager.pendingTasks() + manager.completedTasks()
            }

            Button("Delete First Task") {
                if let first = tasks.first {
                    manager.deleteTask(id: first.id)
                    tasks = manager.pendingTasks() + manager.completedTasks()
                }
            }

            Text("Total Tasks: \(tasks.count)")

            List(tasks) { task in
                Text(task.title)
            }
        }
        .padding()
    }
}
