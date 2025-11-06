//
//  FSSpacing.swift
//  FlashscorePrototype
//
//  Design Tokens - Spacing System (8pt Grid)
//  DO NOT modify without DesignOps approval
//

import SwiftUI

struct FSSpacing {

    // MARK: - Base Unit

    /// Base spacing unit: 8pt
    private static let baseUnit: CGFloat = 8

    // MARK: - Spacing Scale

    /// 4pt - Minimal spacing for tight layouts
    static let xxs: CGFloat = baseUnit * 0.5  // 4

    /// 8pt - Extra small spacing
    static let xs: CGFloat = baseUnit * 1     // 8

    /// 12pt - Small spacing
    static let sm: CGFloat = baseUnit * 1.5   // 12

    /// 16pt - Medium spacing (most common)
    static let md: CGFloat = baseUnit * 2     // 16

    /// 24pt - Large spacing
    static let lg: CGFloat = baseUnit * 3     // 24

    /// 32pt - Extra large spacing
    static let xl: CGFloat = baseUnit * 4     // 32

    /// 40pt - XX large spacing
    static let xxl: CGFloat = baseUnit * 5    // 40

    // MARK: - Component-Specific Spacing

    /// Padding inside cards and containers
    static let cardPadding: CGFloat = md      // 16

    /// Spacing between match rows
    static let matchRowGap: CGFloat = xs      // 8

    /// Horizontal margin for screen edges
    static let screenMargin: CGFloat = md     // 16

    /// Spacing between sections
    static let sectionGap: CGFloat = lg       // 24

    /// Button padding (vertical)
    static let buttonPaddingVertical: CGFloat = sm    // 12

    /// Button padding (horizontal)
    static let buttonPaddingHorizontal: CGFloat = md  // 16

    /// Badge padding
    static let badgePadding: CGFloat = xxs    // 4
}

// MARK: - View Extension for Easy Access

extension View {
    func fsPadding(_ value: CGFloat) -> some View {
        self.padding(value)
    }

    func fsSpacing(_ value: CGFloat) -> some View {
        self.padding(value)
    }
}
