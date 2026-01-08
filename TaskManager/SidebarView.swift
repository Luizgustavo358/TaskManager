//
//  SidebarView.swift
//  TaskManager
//
//  Created by Luiz Gustavo Bragança dos Santos on 07/01/26.
//

import SwiftUI

struct SidebarView: View {
    let userCreatedGroups: [TaskGroup]
    @Binding var selection: TaskSection.all
    
    var body: some View {
        List(selection: $selection) {
            Section("Favorites") {
                ForEach(TaskSection.allCases) { selection in
                    Label(selection.displayName, systemImage: selection.iconName)
                        .tag(selection)
                }
            }
            
            Section("Your Groups") {
                ForEach(userCreatedGroups) { group in
                    Label(group.title, systemImage: "folder")
                        .tag(TaskSection.list(group))
                }
            }
        }
    }
}

#Preview {
    SidebarView(
        userCreatedGroups: TaskGroup.examples(),
        selection: .constant(.all)
    )
        .listStyle(.sidebar)
}
