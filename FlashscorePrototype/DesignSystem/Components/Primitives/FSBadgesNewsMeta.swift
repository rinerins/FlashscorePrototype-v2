//
//  FSBadgesNewsMeta.swift
//  FlashscorePrototype
//
//  Component: News meta badge for updated/sponsored content
//  Category: Primitive
//  Figma Node ID: 9:239 🔑 PRIMARY KEY
//  Figma Component: "Badges/News/Meta"
//  SwiftUI Name: FSBadgesNewsMeta ✅ (Correct naming)
//
//  Props:
//  - type: BadgeType - Badge variant (updated, content)
//  - customText: String? - Optional custom text for content type
//
//  Variants:
//  - Type=Updated: Pink background (#ffe6f3), red text (#ff0046), displays "Updated"
//  - Type=Content: Gray background (#eee), dark text (#001e28), custom text (default "Sponsored content")
//
//  Notes:
//  - Badges have 4px border radius
//  - Padding: 4px horizontal, 2px vertical (Content) or 0px vertical (Updated)
//  - Font: 12pt Regular (labelLRegular)
//

import SwiftUI

/// FlashScore news meta badge component
/// Used for marking updated or sponsored content in news sections
struct FSBadgesNewsMeta: View {

    // MARK: - Badge Type

    enum BadgeType {
        case updated
        case content(text: String)

        var text: String {
            switch self {
            case .updated:
                return "Updated"
            case .content(let text):
                return text
            }
        }

        var backgroundColor: Color {
            switch self {
            case .updated:
                return Color(hex: "ffe6f3")
            case .content:
                return Color(hex: "eeeeee")
            }
        }

        var textColor: Color {
            switch self {
            case .updated:
                return Color(hex: "ff0046")
            case .content:
                return Color(hex: "001e28")
            }
        }

        var verticalPadding: CGFloat {
            switch self {
            case .updated:
                return 0
            case .content:
                return 2
            }
        }
    }

    // MARK: - Properties

    let type: BadgeType

    // MARK: - Constants

    private let horizontalPadding: CGFloat = 4
    private let cornerRadius: CGFloat = 4

    // MARK: - Initialization

    init(type: BadgeType) {
        self.type = type
    }

    // Convenience initializers
    static func updated() -> FSBadgesNewsMeta {
        FSBadgesNewsMeta(type: .updated)
    }

    static func content(_ text: String = "Sponsored content") -> FSBadgesNewsMeta {
        FSBadgesNewsMeta(type: .content(text: text))
    }

    // MARK: - Body

    var body: some View {
        Text(type.text)
            .font(.labelLRegular)
            .foregroundColor(type.textColor)
            .padding(.horizontal, horizontalPadding)
            .padding(.vertical, type.verticalPadding)
            .background(type.backgroundColor)
            .cornerRadius(cornerRadius)
    }
}

// MARK: - Preview

#Preview("News Meta Badges - Both Types") {
    VStack(spacing: 24) {
        VStack(alignment: .leading, spacing: 16) {
            Text("Type: Updated")
                .font(.headingM)
                .foregroundColor(.brandSlateBlack500)

            FSBadgesNewsMeta.updated()
        }

        VStack(alignment: .leading, spacing: 16) {
            Text("Type: Content (Default)")
                .font(.headingM)
                .foregroundColor(.brandSlateBlack500)

            FSBadgesNewsMeta.content()
        }

        VStack(alignment: .leading, spacing: 16) {
            Text("Type: Content (Custom Text)")
                .font(.headingM)
                .foregroundColor(.brandSlateBlack500)

            FSBadgesNewsMeta.content("Partner content")
        }
    }
    .padding()
    .background(Color(hex: "E6E8E8"))
}

#Preview("News Meta Badges - In Context") {
    ScrollView {
        VStack(spacing: 16) {
            // Example: News card with Updated badge
            HStack(spacing: 8) {
                FSBadgesNewsMeta.updated()

                Text("Breaking: Transfer news just in")
                    .font(.bodyMRegular)
                    .foregroundColor(.brandSlateBlack500)

                Spacer()
            }
            .padding()
            .background(Color.white)
            .cornerRadius(8)

            // Example: News card with Sponsored content badge
            HStack(spacing: 8) {
                FSBadgesNewsMeta.content()

                Text("Your team needs you")
                    .font(.bodyMRegular)
                    .foregroundColor(.brandSlateBlack500)

                Spacer()
            }
            .padding()
            .background(Color.white)
            .cornerRadius(8)

            // Example: News card with custom content badge
            HStack(spacing: 8) {
                FSBadgesNewsMeta.content("Ad")

                Text("Check out our latest offers")
                    .font(.bodyMRegular)
                    .foregroundColor(.brandSlateBlack500)

                Spacer()
            }
            .padding()
            .background(Color.white)
            .cornerRadius(8)
        }
        .padding()
    }
    .background(Color(hex: "E6E8E8"))
}

#Preview("News Meta Badges - Size Comparison") {
    VStack(spacing: 16) {
        // Show both badges side by side
        HStack(spacing: 12) {
            FSBadgesNewsMeta.updated()
            FSBadgesNewsMeta.content()
        }

        // Show with different custom texts
        VStack(alignment: .leading, spacing: 8) {
            FSBadgesNewsMeta.content("Sponsored")
            FSBadgesNewsMeta.content("Partner content")
            FSBadgesNewsMeta.content("Ad")
            FSBadgesNewsMeta.content("Promoted")
        }
    }
    .padding()
    .background(Color(hex: "E6E8E8"))
}
