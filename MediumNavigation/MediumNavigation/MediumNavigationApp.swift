//
//  MediumNavigationApp.swift
//  MediumNavigation
//
//  Created by Tolga Taner on 20.08.2025.
//

import SwiftUI

@main
struct MediumNavigationApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
