//
//  FSHeadersListSection.swift
//  FlashscorePrototype
//
//  Component: Section header for widgets and content blocks
//  Category: Composed
//  Figma Node ID: 435:23036 🔑 PRIMARY KEY
//  Figma Component: "Headers/List/Section"
//  SwiftUI Name: FSHeadersListSection ✅ (Correct naming)
//

import SwiftUI

/// FlashScore section header component for content sections
///
/// Flags should always be paired from Assets/Flags (102 available flags including:
/// Argentina, Australia, Belgium, Brazil, Canada, England, France, Germany, Italy,
/// Japan, Mexico, Netherlands, Portugal, Spain, USA, and 87 more)
struct FSHeadersListSection: View {

    // MARK: - Properties

    let title: String
    let type: HeaderType
    let showFlag: Bool
    let flagImageName: String?
    let showLiveBadge: Bool
    let trailingContent: FSSectionHeaderTrailing.TrailingType?

    // MARK: - Header Type

    enum HeaderType {
        case `default`      // Gray background
        case pinned         // Yellow background for favorites

        var backgroundColor: Color {
            switch self {
            case .default:
                return .chalkWhite500  // #EEEEEE
            case .pinned:
                return .yellow50       // #FFF2CE
            }
        }
    }

    // MARK: - Common Flags Helper

    /// Common country/league flags from Assets/Flags
    /// Note: 102 total flags available - use exact asset name (e.g., "England", "USA", "Germany")
    enum CommonFlag {
        case england
        case usa
        case germany
        case france
        case spain
        case italy
        case brazil
        case argentina
        case portugal
        case netherlands
        case belgium
        case mexico
        case japan
        case australia
        case canada

        var assetName: String {
            switch self {
            case .england: return "England"
            case .usa: return "USA"
            case .germany: return "Germany"
            case .france: return "France"
            case .spain: return "Spain"
            case .italy: return "Italy"
            case .brazil: return "Brazil"
            case .argentina: return "Argentina"
            case .portugal: return "Portugal"
            case .netherlands: return "Netherlands"
            case .belgium: return "Belgium"
            case .mexico: return "Mexico"
            case .japan: return "Japan"
            case .australia: return "Australia"
            case .canada: return "Canada"
            }
        }
    }

    // MARK: - Constants

    private let height: CGFloat = 24
    private let horizontalPadding: (leading: CGFloat, trailing: CGFloat) = (16, 10)
    private let verticalPadding: CGFloat = 6

    // MARK: - Initialization

    /// Initialize section header
    /// - Parameters:
    ///   - title: Section title (will be uppercased)
    ///   - type: Header background type (default or pinned)
    ///   - showFlag: Whether to show a flag
    ///   - flagImageName: Flag asset name from Assets/Flags (e.g., "England", "USA", "Germany")
    ///   - showLiveBadge: Whether to show LIVE badge
    ///   - trailingContent: Optional trailing element (icon, label, or disclosure)
    init(
        title: String,
        type: HeaderType = .default,
        showFlag: Bool = false,
        flagImageName: String? = nil,
        showLiveBadge: Bool = false,
        trailingContent: FSSectionHeaderTrailing.TrailingType? = nil
    ) {
        self.title = title
        self.type = type
        self.showFlag = showFlag
        self.flagImageName = flagImageName
        self.showLiveBadge = showLiveBadge
        self.trailingContent = trailingContent
    }

    /// Initialize section header with common flag helper
    /// - Parameters:
    ///   - title: Section title (will be uppercased)
    ///   - type: Header background type (default or pinned)
    ///   - flag: Common flag enum value
    ///   - showLiveBadge: Whether to show LIVE badge
    ///   - trailingContent: Optional trailing element (icon, label, or disclosure)
    init(
        title: String,
        type: HeaderType = .default,
        flag: CommonFlag,
        showLiveBadge: Bool = false,
        trailingContent: FSSectionHeaderTrailing.TrailingType? = nil
    ) {
        self.title = title
        self.type = type
        self.showFlag = true
        self.flagImageName = flag.assetName
        self.showLiveBadge = showLiveBadge
        self.trailingContent = trailingContent
    }

    // MARK: - Body

    var body: some View {
        HStack(spacing: 8) {
            // Left content
            HStack(spacing: 4) {
                // Flag (optional)
                if showFlag, let flagName = flagImageName {
                    Image(flagName)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 18, height: 12)
                }

                // Title
                Text(title.uppercased())
                    .font(.labelLBold)  // 12pt bold
                    .foregroundColor(.greyC500)
                    .lineLimit(1)

                // Live badge (optional)
                if showLiveBadge {
                    FSLiveBadge()
                }
            }

            Spacer(minLength: 0)

            // Trailing content (optional)
            if let trailing = trailingContent {
                FSSectionHeaderTrailing(type: trailing)
            }
        }
        .frame(height: height)
        .padding(.leading, horizontalPadding.leading)
        .padding(.trailing, horizontalPadding.trailing)
        .padding(.vertical, verticalPadding)
        .background(type.backgroundColor)
    }
}

// MARK: - Preview

#Preview("Section Header - Types") {
    VStack(spacing: 0) {
        FSHeadersListSection(
            title: "Default Header"
        )

        FSHeadersListSection(
            title: "Pinned Content",
            type: .pinned
        )

        FSHeadersListSection(
            title: "With Live Badge",
            showLiveBadge: true
        )

        FSHeadersListSection(
            title: "With Flag",
            showFlag: true,
            flagImageName: "USA"
        )

        FSHeadersListSection(
            title: "With Flag Helper",
            flag: .england
        )

        FSHeadersListSection(
            title: "With Icon",
            trailingContent: .icon
        )

        FSHeadersListSection(
            title: "With Label",
            trailingContent: .label("VIEW ALL")
        )

        FSHeadersListSection(
            title: "With Disclosure",
            trailingContent: .disclosure
        )
    }
}

#Preview("Section Header - Match Context") {
    VStack(spacing: 0) {
        // Current Game section
        FSHeadersListSection(
            title: "Current Game"
        )

        VStack(spacing: 8) {
            ForEach(0..<3) { _ in
                HStack {
                    Text("361:321")
                        .font(.caption)
                        .foregroundColor(.brandRed500)
                    Spacer()
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))

        // Odds section
        FSHeadersListSection(
            title: "Odds",
            trailingContent: .disclosure
        )

        VStack(spacing: 12) {
            HStack {
                FSBookmakerLogo(bookmaker: .tipsport)

                Spacer()

                HStack(spacing: 8) {
                    FSOddsContainer(value: "1.44", type: .preferred, showIndicator: true, indicatorDirection: .up)
                    FSOddsContainer(value: "1.44", type: .preMatch, showIndicator: false)
                    FSOddsContainer(value: "1.44", type: .preMatch, showIndicator: true, indicatorDirection: .up)
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))

        // Stats section
        FSHeadersListSection(
            title: "Stats"
        )

        VStack(spacing: 8) {
            ForEach(0..<3) { index in
                HStack {
                    Text("5")
                        .font(.subheadline)
                    Spacer()
                    Text("Title")
                        .font(.subheadline)
                    Spacer()
                    Text("5")
                        .font(.subheadline)
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Section Header - Live Matches") {
    VStack(spacing: 0) {
        // Live streaming section
        FSHeadersListSection(
            title: "Live Streaming",
            flag: .usa,
            trailingContent: .disclosure
        )

        VStack(alignment: .leading, spacing: 12) {
            Text("Title")
                .font(.subheadline)
            Text("1 For new customers at bet365. Min deposit requirement. Free Bets are paid...")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.systemBackground))

        // Live matches section
        FSHeadersListSection(
            title: "Premier League",
            flag: .england,
            showLiveBadge: true,
            trailingContent: .label("VIEW ALL")
        )

        VStack(spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Manchester United")
                    Text("Liverpool")
                }
                .font(.subheadline)

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text("2")
                    Text("2")
                }
                .font(.headline)
                .foregroundColor(.brandRed500)

                Text("65'")
                    .font(.caption)
                    .foregroundColor(.brandRed500)
                    .padding(.horizontal, 8)
            }
        }
        .padding()
        .background(Color(.systemBackground))
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Section Header - All Variants") {
    ScrollView {
        VStack(spacing: 16) {
            Group {
                Text("Default Sections")
                    .font(.headline)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)

                VStack(spacing: 0) {
                    FSHeadersListSection(title: "Who Will Win?")

                    VStack(spacing: 8) {
                        HStack {
                            HStack(spacing: 8) {
                                Image(systemName: "sportscourt.fill")
                                    .foregroundColor(.brandRed500)
                                Text("Team name")
                            }
                            Spacer()
                            Text("1")
                                .foregroundColor(.secondary)
                        }

                        HStack {
                            HStack(spacing: 8) {
                                Image(systemName: "xmark")
                                    .foregroundColor(.secondary)
                                Text("Draw")
                            }
                            Spacer()
                            Text("X")
                                .foregroundColor(.secondary)
                        }

                        HStack {
                            HStack(spacing: 8) {
                                Image(systemName: "sportscourt.fill")
                                    .foregroundColor(.brandRed500)
                                Text("Team name")
                            }
                            Spacer()
                            Text("2")
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding()
                    .background(Color(.systemBackground))
                }
            }

            Group {
                Text("Pinned Sections")
                    .font(.headline)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)

                VStack(spacing: 0) {
                    FSHeadersListSection(
                        title: "Favorites",
                        type: .pinned,
                        trailingContent: .label("MANAGE")
                    )

                    VStack(spacing: 8) {
                        HStack {
                            Text("Manchester United")
                            Spacer()
                            Image(systemName: "star.fill")
                                .foregroundColor(.yellow500)
                        }
                        HStack {
                            Text("Liverpool")
                            Spacer()
                            Image(systemName: "star.fill")
                                .foregroundColor(.yellow500)
                        }
                    }
                    .padding()
                    .background(Color(.systemBackground))
                }
            }

            Group {
                Text("With Flags & Live Badges")
                    .font(.headline)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)

                VStack(spacing: 0) {
                    FSHeadersListSection(
                        title: "Premier League",
                        flag: .england,
                        showLiveBadge: true,
                        trailingContent: .label("ALL MATCHES")
                    )

                    VStack(spacing: 8) {
                        HStack {
                            Text("Man Utd vs Liverpool")
                            Spacer()
                            Text("LIVE")
                                .font(.caption2)
                                .fontWeight(.bold)
                                .foregroundColor(.brandRed500)
                        }
                    }
                    .padding()
                    .background(Color(.systemBackground))
                }
            }

            Group {
                Text("With Trailing Actions")
                    .font(.headline)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)

                VStack(spacing: 0) {
                    FSHeadersListSection(
                        title: "How it works",
                        trailingContent: .icon
                    )

                    Text("Explanation content...")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(Color(.systemBackground))

                    FSHeadersListSection(
                        title: "Sponsored offers",
                        trailingContent: .disclosure
                    )

                    HStack {
                        Text("Special promotion")
                        Spacer()
                        FSBookmakerButton(text: "Claim", bookmaker: .bet365)
                    }
                    .padding()
                    .background(Color(.systemBackground))
                }
            }
        }
        .padding(.vertical)
    }
    .background(Color(.systemGroupedBackground))
}
