//
//  TaskManagerApp.swift
//  TaskManager
//
//  Created by Luiz Gustavo Bragança dos Santos on 07/01/26.
//

import SwiftUI

@main
struct TaskManagerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .commands {
            CommandMenu("Task") {
                Button("Add new Task") {
                    
                }
                .keyboardShortcut(KeyEquivalent("r"), modifiers: .command)
            }
            
            CommandGroup(after: .newItem) {
                Button("Add new Group") {
                    
                }
            }
        }
        
        #if os(macOS)
        WindowGroup("Special window") {
            Text("Special window")
                .frame(minWidth: 200, idealWidth: 300, minHeight: 200)
        }
        .defaultPosition(.leading)
        
        // MARK: - Settings Section
        Settings {
            Text("Settings")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        
        // MARK: -
        MenuBarExtra("Menu") {
            Button("Do something amazing!") {
                //
            }
        }
        #endif
    }
}
