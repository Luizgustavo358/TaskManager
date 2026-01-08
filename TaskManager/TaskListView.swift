//
//  TaskListView.swift
//  TaskManager
//
//  Created by Luiz Gustavo Bragança dos Santos on 07/01/26.
//

import SwiftUI

struct TaskListView: View {
    let title: String
    let tasks: [Task]
    
    var body: some View {
        List(tasks) { task in
            HStack {
                Image(systemName: task.isCompleted ? "largecircle.fill.circle" : "circle")
                Text(task.title)
            }
        }
    }
}

#Preview {
    TaskListView(title: "All", tasks: Task.examples())
}
