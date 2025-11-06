//
//  FSTypography.swift
//  FlashscorePrototype
//
//  Design Tokens - Typography System
//  DO NOT modify without DesignOps approval
//

import SwiftUI

struct FSTypography {

    // MARK: - Font Family

    /// Brand font family: Inter
    private static let fontFamily = "Inter"

    // MARK: - Headline Styles

    static let headlineXL = Font.system(size: 28, weight: .bold, design: .default)
    static let headlineLarge = Font.system(size: 24, weight: .bold, design: .default)
    static let headlineMedium = Font.system(size: 20, weight: .bold, design: .default)
    static let headlineSmall = Font.system(size: 18, weight: .semibold, design: .default)

    // MARK: - Body Styles

    static let bodyLarge = Font.system(size: 16, weight: .regular, design: .default)
    static let bodyMedium = Font.system(size: 14, weight: .regular, design: .default)
    static let bodySmall = Font.system(size: 13, weight: .regular, design: .default)

    // MARK: - Caption Styles

    static let captionLarge = Font.system(size: 12, weight: .medium, design: .default)
    static let captionMedium = Font.system(size: 11, weight: .medium, design: .default)
    static let captionSmall = Font.system(size: 10, weight: .regular, design: .default)

    // MARK: - Specialized Styles

    /// For large scores and numbers
    static let scoreDisplay = Font.system(size: 32, weight: .bold, design: .default)

    /// For live match times
    static let matchTime = Font.system(size: 14, weight: .semibold, design: .default)

    /// For team names in match cards
    static let teamName = Font.system(size: 15, weight: .medium, design: .default)

    /// For button labels
    static let buttonLabel = Font.system(size: 15, weight: .semibold, design: .default)

    /// For badge text
    static let badgeLabel = Font.system(size: 11, weight: .bold, design: .default)
}

// MARK: - View Extension for Easy Access

extension View {
    func fsFont(_ style: Font) -> some View {
        self.font(style)
    }
}
