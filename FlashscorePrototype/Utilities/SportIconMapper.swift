//
//  SportIconMapper.swift
//  FlashscorePrototype
//
//  Utility: Maps sport names to their corresponding asset icon names
//

import Foundation

extension String {
    /// Returns the asset icon name for the sport name
    var sportIconName: String {
        switch self {
        case "Football":
            return FSIconName.sportSoccer
        case "Basketball":
            return FSIconName.sportBasketball
        case "Tennis":
            return FSIconName.sportTennis
        case "Hockey":
            return FSIconName.sportIceHockey
        case "Baseball":
            return FSIconName.sportBaseball
        case "Cricket":
            return FSIconName.sportCricket
        case "Volleyball":
            return FSIconName.sportVolleyball
        case "American Football":
            return FSIconName.sportAmericanFootball
        default:
            // Find the icon name from MockSportsData
            if let sport = MockSportsData.allSports.first(where: { $0.name == self }) {
                return sport.iconName
            }
            // Fallback to soccer icon if sport not found
            return FSIconName.sportSoccer
        }
    }
}
