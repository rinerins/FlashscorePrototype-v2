//
//  FSStreamBadge.swift
//  FlashscorePrototype
//
//  Component: Streaming Badge (Match Stream Badge)
//  Category: Primitive
//  Figma Node ID: 30169:101076 🔑 PRIMARY KEY
//  Figma Component: "Badges/Match/Stream"
//  Correct Name: FSBadgesMatchStream (WRONG: FSStreamBadge - violates naming rule!)
//

import SwiftUI

/// Streaming badge component for displaying streaming providers
/// Used in streaming widgets to show available sources
struct FSStreamBadge: View {

    // MARK: - Badge Type

    enum BadgeType {
        case link           // With logo and external link icon
        case base           // Text only, no background
        case more           // With chevron right icon
    }

    // MARK: - Properties

    let type: BadgeType
    let title: String
    let logo: String?       // Logo asset name (optional)
    let action: (() -> Void)?

    // MARK: - Initialization

    init(
        type: BadgeType = .link,
        title: String,
        logo: String? = nil,
        action: (() -> Void)? = nil
    ) {
        self.type = type
        self.title = title
        self.logo = logo
        self.action = action
    }

    // MARK: - Body

    var body: some View {
        Group {
            switch type {
            case .link:
                linkBadge
            case .base:
                baseBadge
            case .more:
                moreBadge
            }
        }
    }

    // MARK: - Link Badge (Type=Link)

    private var linkBadge: some View {
        Button {
            action?()
        } label: {
            HStack(spacing: 4) {
                // Logo (optional)
                if let logoName = logo {
                    FSIconContainer(
                        customIcon: logoName,
                        size: .xs12
                    )
                    .frame(width: 12, height: 12)
                }

                // Title
                Text(title)
                    .font(Font.caption2Reg)
                    .foregroundColor(Color.brandSlateBlack500)

                // External link icon (8x8)
                FSIconContainer(
                    customIcon: "action-external-link",
                    size: .xxs8,
                    color: Color.greyB500
                )
                .frame(width: 8, height: 8)
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .frame(height: 24)
            .background(Color.white)
            .overlay(
                RoundedRectangle(cornerRadius: 4)
                    .stroke(Color.greyA300, lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: 4))
        }
        .buttonStyle(PlainButtonStyle())
    }

    // MARK: - Base Badge (Type=Base)

    private var baseBadge: some View {
        Text(title)
            .font(Font.caption2Reg)
            .foregroundColor(Color.greyC500)
            .frame(height: 24)
            .clipShape(RoundedRectangle(cornerRadius: 4))
    }

    // MARK: - More Badge (Type=More)

    private var moreBadge: some View {
        Button {
            action?()
        } label: {
            HStack(spacing: 4) {
                // Title
                Text(title)
                    .font(Font.caption2Reg)
                    .foregroundColor(Color.brandSlateBlack500)

                // Chevron right icon (8x8)
                FSIconContainer(
                    customIcon: "action-navigation-chevron-right",
                    size: .xxs8,
                    color: Color.brandSlateBlack500
                )
                .frame(width: 8, height: 8)
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .frame(height: 24)
            .background(Color.white)
            .overlay(
                RoundedRectangle(cornerRadius: 4)
                    .stroke(Color.greyA300, lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: 4))
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Convenience Initializers

extension FSStreamBadge {
    /// Create a link badge with logo
    static func link(
        title: String,
        logo: String,
        action: @escaping () -> Void
    ) -> FSStreamBadge {
        FSStreamBadge(type: .link, title: title, logo: logo, action: action)
    }

    /// Create a link badge without logo
    static func linkNoLogo(
        title: String,
        action: @escaping () -> Void
    ) -> FSStreamBadge {
        FSStreamBadge(type: .link, title: title, logo: nil, action: action)
    }

    /// Create a base text badge
    static func base(title: String) -> FSStreamBadge {
        FSStreamBadge(type: .base, title: title, logo: nil, action: nil)
    }

    /// Create a more badge
    static func more(
        title: String,
        action: @escaping () -> Void
    ) -> FSStreamBadge {
        FSStreamBadge(type: .more, title: title, logo: nil, action: action)
    }
}

// MARK: - Preview

#Preview("Stream Badge - All Types") {
    ScrollView {
        VStack(spacing: 16) {
            // Link with logo
            FSStreamBadge(
                type: .link,
                title: "bet365",
                logo: "action-external-link", // TODO: Replace with actual bookmaker logo
                action: { print("bet365 tapped") }
            )

            // Link without logo
            FSStreamBadge(
                type: .link,
                title: "ESPN+",
                logo: nil,
                action: { print("ESPN+ tapped") }
            )

            // Base (text only)
            FSStreamBadge(
                type: .base,
                title: "Title",
                logo: nil,
                action: nil
            )

            // More
            FSStreamBadge(
                type: .more,
                title: "Title",
                logo: nil,
                action: { print("More tapped") }
            )
        }
        .padding()
    }
    .background(Color.greyA200)
}

#Preview("Stream Badge - Convenience Init") {
    ScrollView {
        VStack(spacing: 16) {
            // Using convenience initializers
            FSStreamBadge.link(
                title: "1xBet",
                logo: "action-search",
                action: { print("1xBet") }
            )

            FSStreamBadge.linkNoLogo(
                title: "DAZN",
                action: { print("DAZN") }
            )

            FSStreamBadge.base(title: "Information")

            FSStreamBadge.more(
                title: "Show more",
                action: { print("Show more") }
            )
        }
        .padding()
    }
    .background(Color.greyA200)
}

#Preview("Stream Badge - Multiple Providers") {
    ScrollView {
        // Simulating streaming widget layout
        LazyVGrid(
            columns: [GridItem(.adaptive(minimum: 80, maximum: 150), spacing: 8)],
            alignment: .leading,
            spacing: 8
        ) {
            FSStreamBadge.linkNoLogo(title: "bet365", action: {})
            FSStreamBadge.linkNoLogo(title: "1xBet", action: {})
            FSStreamBadge.linkNoLogo(title: "Unibet", action: {})
            FSStreamBadge.linkNoLogo(title: "Betway", action: {})
            FSStreamBadge.linkNoLogo(title: "William Hill", action: {})
        }
        .padding(16)
    }
    .background(Color.white)
}
