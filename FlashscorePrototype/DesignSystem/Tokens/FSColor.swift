//
//  FSColor.swift
//  FlashscorePrototype
//
//  Design Tokens - Color System
//  DO NOT modify without DesignOps approval
//

import SwiftUI

extension Color {

    // MARK: - Brand Colors (Primary Palette)

    /// Primary brand color - High energy, attention-grabbing
    /// Hex: #FF0046
    static let brandRed500 = Color(red: 255/255, green: 0/255, blue: 70/255)

    /// Secondary brand color - Trust, stability
    /// Hex: #001E28
    static let brandSlateBlack500 = Color(red: 0/255, green: 30/255, blue: 40/255)

    // MARK: - Semantic Colors

    /// Live match indicator
    static let fsLive = brandRed500

    /// Finished match status
    static let fsFinished = Color.gray

    /// Upcoming/scheduled match
    static let fsScheduled = brandSlateBlack500

    /// Background colors
    static let fsBackground = Color.white
    static let fsBackgroundSecondary = Color(red: 248/255, green: 248/255, blue: 248/255)

    /// Text colors
    static let fsTextPrimary = brandSlateBlack500
    static let fsTextSecondary = Color(red: 102/255, green: 102/255, blue: 102/255)
    static let fsTextInverse = Color.white

    /// Border colors
    static let fsBorder = Color(red: 230/255, green: 230/255, blue: 230/255)
    static let fsBorderActive = brandRed500

    // MARK: - Utility

    /// Helper for hex color initialization
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
