//
//  DataContainer.swift
//  GratefullMoments
//
//  Created by Jonas Mahlburg on 25.11.26.
//

import SwiftData
import SwiftUI

@Observable
@MainActor
class DataContainer {
    let modelContainer: ModelContainer

    var context: ModelContext {
        modelContainer.mainContext
    }

    init(includingSampleMoments: Bool = false) {
        let schema = Schema([
            Moment.self,
        ])

        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: includingSampleMoments)

        do {
            modelContainer = try ModelContainer(for: schema, configurations: [modelConfiguration])
            if includingSampleMoments {
                loadingSampleMoments()
            }
            try context.save()
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }

    private func loadingSampleMoments() {
        for moment in Moment.sampleData {
            context.insert(moment)
        }
    }
}


private let sampleContainer = DataContainer(includingSampleMoments: true)

extension View {
    func sampleDataContainer() -> some View {
        self
            .environment(sampleContainer)
            .modelContainer(sampleContainer.modelContainer)
    }
}
