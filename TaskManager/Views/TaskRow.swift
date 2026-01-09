//
//  TaskRow.swift
//  TaskManager
//
//  Created by Luiz Gustavo Bragança dos Santos on 08/01/26.
//

import SwiftUI

struct TaskRow: View {
    @ObservedObject var task: CDTask
    
    var body: some View {
        HStack {
            Image(systemName: task.isCompleted ? "largecircle.fill.circle" : "circle")
                .onTapGesture {
                    task.isCompleted.toggle()
                }
            
            TextField("New Task", text: $task.title)
                .textFieldStyle(.plain)
            
            Button(action: {
                
            }, label: {
                Text("More")
            })
        }
    }
}

//#Preview {
//    TaskRow()
//}
