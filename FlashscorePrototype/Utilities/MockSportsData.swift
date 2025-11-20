//
//  MockSportsData.swift
//  FlashscorePrototype
//
//  Mock sports data for sport picker
//

import Foundation

struct MockSportsData {
    static let popularSports: [Sport] = [
        Sport(
            name: "Football",
            iconName: "sport-soccer",
            liveCount: 2,
            totalCount: 125,
            isPopular: true
        ),
        Sport(
            name: "Hockey",
            iconName: "sport-ice-hockey",
            liveCount: 2,
            totalCount: 55,
            isPopular: true
        ),
        Sport(
            name: "Tennis",
            iconName: "sport-tennis",
            liveCount: 10,
            totalCount: 381,
            isPopular: true
        ),
        Sport(
            name: "Basketball",
            iconName: "sport-basketball",
            liveCount: 3,
            totalCount: 150,
            isPopular: true
        ),
        Sport(
            name: "Handball",
            iconName: "sport-handball",
            totalCount: 29,
            isPopular: true
        ),
        Sport(
            name: "Volleyball",
            iconName: "sport-volleyball",
            liveCount: 1,
            totalCount: 32,
            isPopular: true
        ),
        Sport(
            name: "Darts",
            iconName: "sport-darts",
            totalCount: 23,
            isPopular: true
        ),
        Sport(
            name: "MMA",
            iconName: "sport-mma",
            totalCount: 2,
            isPopular: true
        ),
    ]

    static let otherSports: [Sport] = [
        Sport(
            name: "Aussie rules",
            iconName: "sport-aussie-rules",
            totalCount: 1
        ),
        Sport(
            name: "Badminton",
            iconName: "sport-badminton",
            liveCount: 1,
            totalCount: 25
        ),
        Sport(
            name: "Bandy",
            iconName: "sport-bandy",
            totalCount: 6
        ),
        Sport(
            name: "Beach soccer",
            iconName: "sport-beach-football",
            totalCount: 6
        ),
        Sport(
            name: "Beach volleyball",
            iconName: "sport-beach-volleyball",
            totalCount: 2
        ),
        Sport(
            name: "Box",
            iconName: "sport-mma",
            totalCount: 0
        )
    ]

    static var allSports: [Sport] {
        popularSports + otherSports
    }
}
