//
//  GratefullMomentsApp.swift
//  GratefullMoments
//
//  Created by Jonas Mahlburg on 25.11.26.
//

import SwiftUI
import SwiftData

@main
struct GratefullMomentsApp: App {
    let dataContainer = DataContainer()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(dataContainer)
        }
        .modelContainer(dataContainer.modelContainer)
    }
}
