//
//  StreakCalculatorTests.swift
//  GratefullMomentsTests
//
//  Created by Jonas Mahlburg on 02.12.26.
//

import Testing
import Foundation
@testable import GratefullMoments


struct StreakCalculatorTests {
    let streakCalculator = StreakCalculator()
    let now = Date.now

    @Test func testCalculations() {
        let days = [-2, -1]
        let expectedStreak = 2

        let moments = days.map {
            let date = Calendar.current.date(byAdding: .day, value: $0, to: .now)!
            return Moment(title: "", note: "", timestamp: date)
        }

        let streak = streakCalculator.calculateStreak(for: moments)
        #expect(streak == expectedStreak)
    }

}
