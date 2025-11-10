// XPTests.swift
// DailyQuestTests

import XCTest
@testable import DailyQuest

final class XPTests: XCTestCase {
    func testLevelUpAfterTenTasks() {
        let persistence = PersistenceController.inMemory()
        let context = persistence.context
        let game = GameViewModel(context: context)

        // Precondition
        XCTAssertEqual(game.level, 1)
        XCTAssertEqual(game.currentXP, 0)

        for _ in 0..<10 { game.addXPForCompletedTask() }

        XCTAssertEqual(game.level, 2, "Level should increase to 2 after 100 XP")
        XCTAssertEqual(game.currentXP, 0, "Current XP should roll over to 0 after leveling up")
        XCTAssertEqual(game.totalXP, 100, "Total XP should be 100 after 10 tasks")
    }
}
