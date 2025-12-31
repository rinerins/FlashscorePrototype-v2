//
//  FSIconNames.swift
//  FlashscorePrototype
//
//  Icon name constants for navigation bar and UI components
//  Maps to Assets.xcassets/Icons/
//

import Foundation

/// Icon name constants for FlashScore design system
/// Use these constants instead of raw strings for type safety
enum FSIconName {

    // MARK: - Navigation Icons

    /// Back arrow / chevron left
    static let chevronLeft = "action-navigation-back"

    /// Chevron down (for dropdowns)
    static let chevronDown = "action-navigation-dropdown"

    /// Close X button
    static let close = "action-navigation-close"

    /// Burger menu
    static let menu = "action-navigation-burger-menu"

    /// Add / Plus button
    static let add = "action-navigation-add"

    /// Up arrow
    static let arrowUp = "action-navigation-arrow-up"

    /// Down arrow
    static let arrowDown = "action-navigation-arrow-down"

    /// Left arrow
    static let arrowLeft = "action-navigation-arrow-left"

    /// Right arrow
    static let arrowRight = "action-navigation-arrow-right"

    /// Chevron right
    static let chevronRight = "action-navigation-chevron-right"

    // MARK: - Action Icons

    /// Search / magnifying glass
    static let search = "action-search"

    /// Share
    static let share = "action-share"

    /// Share (Android style)
    static let shareAndroid = "action-share-android"

    /// Settings gear
    static let settings = "action-navigation-settings"

    /// Settings gear (alternative)
    static let settingsAlt = "action-navigation-settings-alt"

    /// Gift box
    static let gift = "action-state-gift"

    // MARK: - User/Profile Icons

    /// User profile
    static let profile = "action-state-user"

    /// User logged in
    static let profileLogged = "action-state-user-logged"

    /// User plus / add user
    static let profileAdd = "action-state-user-plus"

    // MARK: - State Icons

    /// Favorite (inactive)
    static let favorite = "action-state-favorite"

    /// Favorite (active/filled)
    static let favoriteActive = "action-state-favorite-active"

    /// Bell notification
    static let bell = "notification-additional"

    // MARK: - Navigation Tab Icons

    /// Live tab
    static let live = "action-navigation-live"

    /// Games/matches tab
    static let games = "action-navigation-games"

    /// Leagues tab
    static let leagues = "action-navigation-leagues"

    /// News tab
    static let news = "action-navigation-news"

    // MARK: - Sport Icons

    /// Soccer/Football
    static let sportSoccer = "sport-soccer"

    /// Basketball
    static let sportBasketball = "sport-basketball"

    /// Tennis
    static let sportTennis = "sport-tennis"

    /// Ice Hockey
    static let sportIceHockey = "sport-ice-hockey"

    /// Baseball
    static let sportBaseball = "sport-baseball"

    /// American Football
    static let sportAmericanFootball = "sport-american-football"

    /// Cricket
    static let sportCricket = "sport-cricket"

    /// Volleyball
    static let sportVolleyball = "sport-volleyball"
}
