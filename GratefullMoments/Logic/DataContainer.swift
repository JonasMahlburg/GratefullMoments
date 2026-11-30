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
    var badgeManager: BadgeManager

    var context: ModelContext {
        modelContainer.mainContext
    }

    init(includingSampleMoments: Bool = false) {
        let schema = Schema([
            Moment.self,
            Badge.self
        ])

        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: includingSampleMoments)

        do {
            modelContainer = try ModelContainer(for: schema, configurations: [modelConfiguration])
            badgeManager = BadgeManager(modelContainer: modelContainer)

            try badgeManager.loadBadgesIfNeeded()

            if includingSampleMoments {
                try loadingSampleMoments()
            }
            try context.save()
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }

    private func loadingSampleMoments() throws {
        for moment in Moment.sampleData {
            context.insert(moment)
            try badgeManager.unlockBadges(newMoment: moment)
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
